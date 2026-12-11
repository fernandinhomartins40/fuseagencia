#!/usr/bin/env bash
# Executado NA VPS pelo GitHub Actions. Mexe só no projeto compose "fuseagencia".
#
# Sobe a imagem nova e confere /healthz e a página inicial. Se a nova não subir ou não
# responder, volta para a versão anterior (images.env.previous) e sai com erro.
set -euo pipefail

APP_DIR="${APP_DIR:-/root/fuseagencia/deploy}"
: "${FUSEAGENCIA_WEB_IMAGE:?imagem não informada}"
PORT=3700
HEALTH_ATTEMPTS="${HEALTH_ATTEMPTS:-30}"
HEALTH_SLEEP="${HEALTH_SLEEP:-2}"

cd "$APP_DIR"

case "$FUSEAGENCIA_WEB_IMAGE" in
  *@sha256:*) ;;
  *) echo "ERRO: imagem sem digest: $FUSEAGENCIA_WEB_IMAGE"; exit 1 ;;
esac

printf 'FUSEAGENCIA_WEB_IMAGE=%s\n' "$FUSEAGENCIA_WEB_IMAGE" > images.env.new
# Daqui em diante a imagem vem só dos arquivos images.env*. O compose dá preferência à variável
# do ambiente sobre o --env-file: sem este unset, a volta subiria de novo a imagem nova.
unset FUSEAGENCIA_WEB_IMAGE

# images.env só passa a apontar para a nova depois do pull, para não ficar apontando para uma
# imagem que nem chegou à VPS.
docker compose --env-file images.env.new pull
anterior=""
if [ -f images.env ]; then
  cp images.env images.env.previous
  anterior=images.env.previous
fi
mv images.env.new images.env

site_responde() {
  local _
  for _ in $(seq 1 "$HEALTH_ATTEMPTS"); do
    if curl -fsS --max-time 3 "http://127.0.0.1:$PORT/healthz" >/dev/null \
       && curl -fsS --max-time 3 "http://127.0.0.1:$PORT/" | grep -q "FUSE AGENCIA LTDA"; then
      return 0
    fi
    sleep "$HEALTH_SLEEP"
  done
  return 1
}

echo "Aguardando o site responder em 127.0.0.1:$PORT..."
if docker compose --env-file images.env up -d --remove-orphans && site_responde; then
  echo "OK: fuseagencia-web no ar ($(cut -d= -f2- images.env))"
  exit 0
fi

echo "ERRO: o site não respondeu. Logs:"
docker compose --env-file images.env logs --tail 50 web || true
if [ -n "$anterior" ] && ! cmp -s "$anterior" images.env; then
  echo "Voltando para a versão anterior..."
  cp images.env images.env.failed
  cp "$anterior" images.env
  if docker compose --env-file images.env up -d --remove-orphans && site_responde; then
    echo "Versão anterior de volta no ar. O deploy falhou."
  else
    echo "ERRO GRAVE: a versão anterior também não respondeu."
  fi
else
  echo "Sem versão anterior para voltar."
fi
exit 1
