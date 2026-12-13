# Site FUSE Agência: plano de produto (site comercial da agência)
> Gerado em 13/12/2026 a partir da auditoria FUSE e de pesquisa de mercado. Commit: 3e8ed8e (main, 29/10/2026). Para implementar com o Claude Code: comece pela seção 9.

Este arquivo é para morar em `docs/produto/PLANO-DE-PRODUTO.md` do repositório `fuseagencia`. Caminhos relativos à raiz desse repositório. Aqui o "produto" é o próprio site: a vitrine que precisa transformar visita em conversa e conversa em projeto.

---

## 1. Resumo em uma página

**O que é.** O site institucional da FUSE Agência (FUSE AGENCIA LTDA, Guarapuava/PR, desde 2021): uma página única em HTML estático servida por nginx num contêiner, mais a política de privacidade. Apresenta a agência ("Ideias que se transformam em resultados"), seis serviços (aplicativos, software sob medida, websites, UI/UX, branding, consultoria em TI), o processo em quatro etapas e o contato por e-mail e telefone.

**Para quem.** Donos de pequenas e médias empresas, gestores e empreendedores (principalmente do Paraná, mas atendíveis de qualquer lugar) que precisam de um aplicativo, um sistema ou um site e procuram quem faça.

**Por que alguém contrataria pela página.** Hoje a página diz o que a FUSE faz, mas não **prova**. A FUSE tem um ativo que poucas agências do porte têm: 22 produtos próprios (startups) e 8 clientes no catálogo do Fuse Control, vários no ar com domínio próprio. Mostrar isso (portfólio, casos, números) é o que faz alguém pedir orçamento.

**Estado atual em uma frase.** No ar (respondeu em 11/12/2026), bonito e leve, com deploy por GitHub Actions, mas sem portfólio, sem formulário, sem botão de WhatsApp, sem `sitemap.xml` nem `robots.txt`, sem medição e sem testes; uma correção de deploy do piloto ainda não foi enviada.

**Nota da matriz:** 32/100 (classe B; publicação 11/11, mas testes 0/18, segurança 4/18, documentação 0/12, produto 0/12).

**Recomendação: levar ao mercado como site comercial.** Transformar a página única num site de captação com oferta clara, portfólio com os apps da casa, casos, páginas por serviço e por cidade, e captura de contato (WhatsApp e formulário) medida.

**Três próximos passos.**
1. Enviar a correção do deploy (piloto 250a52d) e criar `robots.txt`, `sitemap.xml` e a imagem de compartilhamento (tarefas 1 e 2).
2. Botão de WhatsApp com mensagem pronta e formulário curto de orçamento (tarefa 3).
3. Portfólio com 8 a 12 projetos escolhidos pelo Charles (tarefa 4).

---

## 2. Nome, marca e domínio

- **Nome:** FUSE Agência. **Domínio:** `fuseagencia.com.br` (com `www`), VPS-B; e-mail na Hostinger Mail (mapa de DNS).
- **O nome combina?** Sim. Curto, fácil de falar, e a marca "FUSE" já amarra os produtos próprios (Fuse Control, FusAI, Fuse Acesso). A palavra "Agência" pode soar como agência de publicidade; o título da página resolve isso ("Desenvolvimento de Software, Aplicativos e Design"). Manter.
- **Marca:** a pasta `brand/` tem logo, emblema, mascotes e o painel de identidade visual (16 MB de PNG). Ela não vai para a imagem do site (o `.dockerignore` só leva `index.html`, `privacidade.html`, `assets/` e `docker/nginx.conf`), o que está certo.
- **Versão anterior:** o repositório `fuseagencia3` (dezembro de 2025) é uma versão antiga, segundo a ficha. Não foi lido nesta rodada. Recomendação: conferir se há textos, casos ou imagens que valham trazer e depois arquivar o repositório no GitHub.

---

## 3. O que o produto faz hoje

| Item | Evidência |
|---|---|
| Página única com seções Início, Sobre, Serviços, Como trabalhamos e Contato | `index.html` (âncoras `#inicio`, `#sobre`, `#servicos`, `#processo`, `#contato`) |
| Título, descrição, `canonical`, Open Graph e dados estruturados `Organization` (nome legal, CNPJ, e-mail, telefone, cidade, data de fundação) | `index.html` bloco `<head>` |
| Seis serviços: Aplicativos, Software sob medida, Websites, UI/UX Design, Branding, Consultoria em TI | `index.html` seção Serviços |
| Processo em 4 etapas (Descoberta, Design, Desenvolvimento, Lançamento) | `index.html` seção Como trabalhamos |
| Contato por `mailto:` e `tel:` | `index.html` seção Contato |
| Política de privacidade | `privacidade.html` |
| Ícones Lucide embutidos em SVG; imagens em WebP | `index.html`, `assets/img/*.webp` |
| Fontes Sora e Caveat carregadas do Google Fonts | `index.html` `<link href="https://fonts.googleapis.com/...">` |
| nginx com gzip, `nosniff`, `X-Frame-Options`, `Referrer-Policy`, cache de 30 dias em `/assets/`, `/healthz` | `docker/nginx.conf` |
| Contêiner nginx 1.27 alpine com healthcheck | `Dockerfile` |
| Deploy por push na main: imagem por digest no GHCR, SSH com chave de host fixada, verificação pública | `.github/workflows/deploy.yml`, `deploy/deploy.sh` |
| Configuração do nginx do host e HTTPS por workflow manual | `.github/workflows/setup-https.yml`, `deploy/host-nginx/fuseagencia.com.br.conf`, `deploy/setup-host.sh` |

---

## 4. O que falta ou está quebrado

| # | Problema | Evidência | Gravidade |
|---|---|---|---|
| S1 | Volta do deploy não funcionava (compose prioriza ambiente; `up` com erro encerrava sem volta; `images.env` trocado antes do pull). Corrigido no piloto (250a52d), **não enviado**. | `26-pilots/fuseagencia/REGISTRO.md` | Alta |
| S2 | Sem portfólio, casos, depoimentos ou números. Nada prova o que a página afirma. | `index.html` (sem seção de projetos) | Alta (conversão) |
| S3 | Sem botão de WhatsApp nem formulário: só `mailto:` e `tel:`. 75% das empresas apontam o WhatsApp como melhor canal de primeiro contato (RD Station 2026). | `index.html`; `grep wa.me` sem resultado | Alta |
| S4 | Sem `robots.txt` e sem `sitemap.xml`. | listagem de arquivos | Média |
| S5 | Só uma página: não há página por serviço, por segmento ou por cidade, então o site só ranqueia pelo nome. | listagem de arquivos | Alta (SEO) |
| S6 | Sem medição (analytics, eventos de clique no WhatsApp, formulário) nem banner de consentimento. | `grep gtag/analytics` sem resultado | Média |
| S7 | Imagem de compartilhamento é o ícone 512 px, não uma imagem 1200x630. | `og:image` em `index.html` | Baixa |
| S8 | Fontes do Google carregadas de fora: custo de desempenho e envio do IP do visitante ao Google sem consentimento (LGPD; inferido). | `index.html` | Baixa |
| S9 | Várias imagens sem `width` e `height` (risco de deslocamento de layout) e a imagem principal sem prioridade de carregamento. | `index.html` tags `<img>` | Baixa |
| S10 | Sem página 404 própria e sem cabeçalhos `Content-Security-Policy` e `Strict-Transport-Security` no nginx do contêiner (podem estar no host; conferir). | `docker/nginx.conf` | Baixa |
| S11 | Sem testes no CI (nem validação de HTML, links quebrados ou Lighthouse). | ficha; registro do piloto | Média |
| S12 | Sem README nem `CLAUDE.md`. | listagem de arquivos | Baixa |
| S13 | Não há Perfil da Empresa no Google ligado ao site (não conferido; inferido pela ausência de link ou mapa). | `index.html` | Média |

---

## 5. Pesquisa de mercado

### 5.1 Público e problema

- **Quem compra:** pequenas e médias empresas que querem um app, um sistema ou um site, e startups que precisam de um time técnico terceirizado. 82% dos pequenos negócios já vendem pelo WhatsApp (Sebrae, 2026), então automação e integração com WhatsApp são pedidos naturais.
- **O problema do comprador:** não sabe quanto custa, tem medo de pagar e não receber, e não sabe avaliar qualidade técnica. Por isso procura prova (portfólio, casos, avaliações) e preço de referência.
- **Preço de referência no Brasil:** desenvolver um app custa em média de R$ 15.000 a R$ 30.000, podendo ir de R$ 10.000 a mais de R$ 50.000; app comercial a partir de R$ 20.000; e-commerce de R$ 30.000 a R$ 70.000; web app a partir de R$ 20.000 (Cronoshare, 05/01/2026, valores indicativos).
- **Mercado:** TI no Brasil somou US$ 67,8 bilhões em 2025, com software representando 32,1% do investimento e serviços 20% (ABES, 01/04/2026).

### 5.2 Concorrentes

| Nome | País | O que faz | Preço público | Ponto forte | Ponto fraco | Fonte |
|---|---|---|---|---|---|---|
| Software houses listadas no Clutch Brasil (ex.: Ateliware, Cheesecake Labs) | Brasil | Desenvolvimento sob medida | Faixa por hora de US$ 25 a 49 ou US$ 50 a 99; projeto mínimo de US$ 5.000 (Ateliware) a US$ 50.000 (Cheesecake Labs) | Avaliações verificadas e casos internacionais | Caras para pequena empresa | https://clutch.co/br/developers |
| Freelancers em plataformas (GetNinjas e similares) | Brasil | Apps e sites por demanda | Hora de R$ 30 (remoto) a R$ 250 (Rio de Janeiro), segundo levantamento | Barato | Risco de abandono, sem suporte | https://www.cronoshare.com.br/quanto-custa/desenvolver-app ; https://www.getninjas.com.br/design-e-tecnologia/aplicativos-para-celular-e-redes-sociais/pr/guarapuava |
| Plataformas de baixo código e construtores de site | Internacional | Faça você mesmo | Varia | Rápido e barato | Limitado para sistemas sob medida | não levantado |
| Agências e empresas de TI de Guarapuava e região | Brasil (PR) | Sites, sistemas, TI | Não achei preços públicos | Proximidade | Não levantei quais têm portfólio forte | https://www.getninjas.com.br/design-e-tecnologia/servicos-de-ti/pr/guarapuava |

**A própria FUSE já vendeu oferta com preço fechado:** a landing antiga recuperada no repositório `fusesite` tinha o título "Fuse Agência | Landing Pages Profissionais por R$ 375" (`fusesite/legacy/fusesite-landing/src/pages/Index.tsx`). Isso mostra que ofertas com preço visível já foram testadas pela casa.

### 5.3 Tamanho e tendências

- ABES: mercado de TI do Brasil cresceu em 2025 e deve crescer 5,3% em 2026; a ABES também publicou notícia com o título "IA generativa e agentes inteligentes lideram os investimentos no mercado de software no Brasil" (https://abes.org.br/ia-generativa-e-agentes-inteligentes-lideram-os-investimentos-no-mercado-de-software-no-brasil/; só o título foi visto nesta rodada).
- Busca local: perfis da empresa no Google e WhatsApp são o caminho mais citado para pequenos negócios gerarem contatos locais (vários guias de 2026 encontrados na busca; não há número consolidado com fonte primária).

### 5.4 O que faz o cliente pagar e o que reclama

- **Paga por (inferido):** prova de que a agência entrega (apps no ar), preço de referência, prazo, suporte depois do lançamento, e alguém que fale a língua do negócio.
- **Reclamações comuns no setor:** não levantei avaliações nesta rodada. O próprio guia do Sebrae PR sobre orçamento de software sob medida trata de fatores que confundem o cliente (https://sebraepr.com.br/comunidade/artigo/software-house-fatores-que-influenciam-no-orcamento-de-um-software-sob-medida; não lido por inteiro).

### 5.5 Diferencial possível

1. **"Fazemos produtos, não só projetos":** 22 produtos próprios no catálogo, vários no ar. Poucos concorrentes do porte podem mostrar isso.
2. **Velocidade com IA:** a FUSE usa Claude Code, MCP e automação em todos os produtos (Fuse Control, ZapFuse); isso pode virar promessa de prazo menor.
3. **Pacotes com preço "a partir de"** (como a antiga landing de R$ 375), que reduzem o medo do orçamento.
4. **Suporte e hospedagem contínuos** (a FUSE opera as VPS e monitora tudo pelo Fuse Control): vender manutenção mensal.
5. **Produtos prontos que viram projetos:** um cliente pode começar com um produto FUSE (ex.: Kondify, VeloMail) personalizado, em vez de começar do zero.

---

## 6. Proposta de produto (o site comercial)

**Posicionamento em uma frase.** "A FUSE cria e mantém aplicativos, sistemas e sites que funcionam de verdade: veja os produtos que já colocamos no ar."

**Cliente ideal.** Empresa de 5 a 200 funcionários no Paraná ou em qualquer lugar do Brasil, com um processo que hoje vive em planilha e WhatsApp, e orçamento de R$ 10.000 a R$ 150.000 por projeto (faixa inferida das referências de preço da seção 5.1).

**Estrutura do site sugerida.**

| Página | Objetivo |
|---|---|
| Início | Promessa, prova rápida (logos e números), serviços, chamada para WhatsApp |
| Portfólio (`/portfolio`) e uma página por caso (`/portfolio/<projeto>`) | Provar com projetos reais: problema, solução, resultado, tecnologia, imagem |
| Produtos FUSE (`/produtos`) | Vitrine dos SaaS próprios, com link para cada site |
| Serviços (`/servicos/aplicativos`, `/servicos/sistemas`, `/servicos/sites`, `/servicos/design`, `/servicos/consultoria-ia`) | SEO por serviço e explicação com "a partir de" |
| Planos de manutenção (`/manutencao`) | Receita recorrente: hospedagem, monitoramento, atualizações |
| Sobre (`/sobre`) | Pessoas, história desde 2021, cidade |
| Blog (`/blog`) | SEO e autoridade |
| Contato (`/contato`) | Formulário curto, WhatsApp, agenda de reunião |
| Páginas locais (`/desenvolvimento-de-software-guarapuava` e cidades vizinhas) | SEO local |

**Ofertas com preço de referência (sugestão, decisão do Charles).**

| Oferta | "A partir de" sugerido | Lógica |
|---|---|---|
| Landing page profissional | R$ 990 | A FUSE já ofertou a R$ 375 na landing antiga; o valor sugerido inclui domínio, hospedagem do primeiro ano e medição (inferido) |
| Site institucional | R$ 3.500 | Faixa típica de site de pequena empresa (inferido; não achei fonte pública confiável) |
| Sistema web sob medida | R$ 20.000 | Referência Cronoshare: web app a partir de R$ 20.000 |
| Aplicativo iOS e Android | R$ 25.000 | Referência Cronoshare: app comercial a partir de R$ 20.000, média R$ 15.000 a 30.000 |
| Manutenção e hospedagem | R$ 290/mês | Recorrência; inclui monitoramento pelo Fuse Control (inferido) |

**Canais de aquisição.** Busca orgânica (serviço + cidade), Perfil da Empresa no Google, indicação de clientes, conteúdo no LinkedIn e Instagram com bastidores dos produtos, e o próprio ZapFuse/Campanhas para nutrir contatos que pediram orçamento.

**Funil.** Visita, prova (portfólio), chamada clara ("Fale no WhatsApp" com mensagem pronta e "Pedir orçamento" com 4 campos), resposta em até 1 hora útil, reunião de descoberta (agenda online), proposta.

---

## 7. Inventário completo de melhorias

| ID | Área | Melhoria | Por que importa | Prio | Esforço | Critério de pronto |
|---|---|---|---|---|---|---|
| SA-001 | infraestrutura | Enviar a correção do deploy (piloto 250a52d) | Volta quebrada (S1) | P0 | P | Teste 20/20 no job `test` |
| SA-002 | qualidade | README e `CLAUDE.md` (estrutura, deploy, como editar textos e imagens) | S12 | P0 | P | Arquivos revisados |
| SA-003 | marketing/SEO | `robots.txt` e `sitemap.xml` gerados no build | S4 | P0 | P | Os dois respondem 200; sitemap lista todas as páginas |
| SA-004 | marketing/SEO | Imagem Open Graph 1200x630 com a marca e o lema | Compartilhamento no WhatsApp e LinkedIn (S7) | P1 | P | Prévia correta no validador de compartilhamento |
| SA-005 | vendas | Botão flutuante de WhatsApp com mensagem pronta por página ("Olá, vim pela página de aplicativos") | Canal preferido (S3) | P0 | P | Botão em todas as páginas; clique medido |
| SA-006 | vendas | Formulário curto de orçamento (nome, WhatsApp, tipo de projeto, orçamento aproximado) com envio por e-mail (VeloMail) e proteção contra robôs | Captura de quem não quer conversar agora (S3) | P0 | M | Envio chega ao e-mail; teste do formulário; honeypot e limite por IP |
| SA-007 | vendas | Agenda de reunião de descoberta (link para agenda online) | Encurta o caminho | P2 | P | Link na página de contato |
| SA-008 | produto | Portfólio com 8 a 12 projetos (startups no ar e clientes que autorizarem), uma página por caso | Prova (S2) | P0 | M | Página `/portfolio` e páginas de caso com problema, solução, resultado e imagem |
| SA-009 | produto | Página "Produtos FUSE" com os SaaS próprios que estão no ar e link para cada um | Diferencial 5.5 | P1 | P | Só produtos com domínio respondendo, conferido pelo Fuse Control |
| SA-010 | produto | Números da casa na Início (anos, projetos entregues, produtos no ar, aplicações monitoradas) | Prova rápida | P1 | P | Números confirmados pelo Charles |
| SA-011 | produto | Depoimentos de clientes com autorização escrita | Prova social | P1 | M | 3 depoimentos com nome da empresa e autorização guardada |
| SA-012 | marketing/SEO | Páginas por serviço com texto próprio, perguntas frequentes e dados estruturados `Service` e `FAQPage` | SEO (S5) | P1 | M | 5 páginas publicadas e no sitemap |
| SA-013 | marketing/SEO | Páginas locais (Guarapuava e 3 cidades da região) com conteúdo útil, não só troca de nome | SEO local (S5) | P2 | M | 4 páginas; nenhuma duplicada |
| SA-014 | marketing/SEO | Perfil da Empresa no Google criado ou revisado, com link para o site e dados iguais aos do rodapé | Busca local (S13) | P1 | P | Perfil verificado (ação do Charles) |
| SA-015 | marketing/SEO | Google Search Console e Bing Webmaster com o sitemap enviado | Medir busca | P1 | P | Propriedades verificadas (ação do Charles) |
| SA-016 | marketing/SEO | Blog estático (Markdown para HTML no build) com 6 artigos iniciais ("quanto custa um app", "sistema ou planilha", "WhatsApp oficial explicado") | Autoridade e SEO | P2 | M | Gerador de blog no build; 6 artigos |
| SA-017 | marketing/SEO | Dados estruturados `LocalBusiness` além de `Organization` | SEO local | P2 | P | Validador sem erros |
| SA-018 | marketing/SEO | Títulos e descrições únicos por página | SEO | P1 | P | Teste no CI recusa título repetido |
| SA-019 | UX | Navegação de várias páginas com menu no celular e rodapé completo | Site deixa de ser página única | P1 | M | Menu funciona em 390 px e com teclado |
| SA-020 | UX | Página 404 própria com links úteis | S10 | P2 | P | 404 personalizada servida pelo nginx |
| SA-021 | UX | Acessibilidade: contraste, foco visível, textos alternativos nas imagens decorativas e informativas | Inclusão e SEO | P1 | P | Lighthouse Acessibilidade acima de 95 |
| SA-022 | qualidade | Desempenho: `width`/`height` em todas as imagens, `fetchpriority` na principal, fontes servidas do próprio site | S8, S9 | P1 | P | Lighthouse Desempenho acima de 90 no celular |
| SA-023 | LGPD | Fontes locais (sem Google Fonts) | S8 | P1 | P | Nenhuma requisição a `fonts.googleapis.com` |
| SA-024 | LGPD | Medição com consentimento (banner simples) ou ferramenta sem cookies | S6 | P1 | M | Eventos medidos só após consentimento, ou ferramenta sem cookies documentada |
| SA-025 | LGPD | Atualizar a política de privacidade com formulário, WhatsApp e medição | Coerência legal | P1 | P | Texto revisado pelo Charles |
| SA-026 | vendas | Eventos de conversão: clique no WhatsApp, envio do formulário, clique em telefone e e-mail | Saber o que funciona | P1 | P | Painel de medição mostra os quatro eventos |
| SA-027 | vendas | Página de planos de manutenção e hospedagem | Receita recorrente | P2 | P | Página publicada com preço "a partir de" |
| SA-028 | vendas | Página de ofertas com preço "a partir de" | Reduz medo do orçamento | P1 | P | Valores aprovados pelo Charles |
| SA-029 | segurança | CSP e HSTS no nginx (contêiner ou host) | S10 | P2 | P | Cabeçalhos presentes; teste no CI |
| SA-030 | segurança | Endpoint do formulário isolado (serviço pequeno ou função no Fuse Control) com limite de tamanho e de frequência | Formulário é a única entrada de dados | P1 | M | Teste de carga leve e de corpo grande recusado |
| SA-031 | qualidade | CI com validação de HTML, links quebrados e Lighthouse | S11 | P1 | M | Job falha com link quebrado ou nota abaixo da meta |
| SA-032 | qualidade | Gerador estático simples (ex.: Eleventy ou Astro) para várias páginas e blog, mantendo o visual atual | Manter dezenas de páginas à mão é inviável | P1 | M | Build gera o mesmo visual; contêiner continua nginx |
| SA-033 | infraestrutura | Monitorar o site no Fuse Control (já está no catálogo) e alertar quando o formulário falhar | Não perder contato | P2 | P | Alerta de formulário com erro |
| SA-034 | marketing/SEO | Página em inglês resumida para clientes de fora | Clientes internacionais pagam em dólar (Clutch mostra faixa US$ 25 a 99 por hora) | P3 | M | `/en` com hreflang |
| SA-035 | produto | Seção "Como usamos IA para entregar mais rápido" com exemplos reais (sem segredos) | Diferencial 5.5 | P2 | P | Seção publicada |
| SA-036 | suporte | Resposta automática no WhatsApp da agência para fora do horário (pelo módulo Campanhas, atendimento com IA restrito à base da agência) | Responder rápido | P3 | M | Mensagem automática fora do horário |
| SA-037 | qualidade | Arquivar o repositório antigo `fuseagencia3` depois de conferir o que aproveitar | Evitar confusão | P3 | P | Repositório arquivado |
| SA-038 | marketing/SEO | Calendário de conteúdo mensal (2 artigos e 4 posts por mês) | Constância | P3 | P | Calendário em `docs/conteudo.md` |

---

## 8. Roteiro em fases

**Fase 0: arrumar a casa (2 a 3 dias).** Itens: SA-001, SA-002, SA-003, SA-004, SA-005. Saída: deploy com volta testada, robots e sitemap, botão de WhatsApp medido.

**Fase 1: site que converte (2 a 3 semanas).** Itens: SA-006, SA-008, SA-009, SA-010, SA-018, SA-019, SA-021, SA-022, SA-023, SA-024, SA-025, SA-026, SA-028, SA-030, SA-031, SA-032, SA-014, SA-015. Saída: portfólio no ar, formulário funcionando, medição com consentimento, Lighthouse acima de 90.

**Fase 2: SEO e autoridade (1 a 2 meses).** Itens: SA-011, SA-012, SA-013, SA-016, SA-017, SA-020, SA-027, SA-029, SA-033, SA-035. Saída: 5 páginas de serviço, 4 locais, 6 artigos, primeiros contatos vindos de busca orgânica.

**Fase 3: crescimento.** Itens: SA-007, SA-034, SA-036, SA-037, SA-038. Saída: meta de contatos por mês atingida (seção 10).

---

## 9. Plano de execução para o Claude Code

Regras: push na `main` publica o site; trabalhe em branch e PR. Hoje o site é HTML puro; a tarefa 5 introduz um gerador estático, e as tarefas seguintes assumem esse gerador. Não coloque dados pessoais de clientes sem autorização escrita.

### Tarefa 1: correção do deploy e documentação
- **Fecha:** SA-001, SA-002. **Arquivos:** `deploy/deploy.sh`, `.github/workflows/deploy.yml`, teste do deploy, `README.md`, `CLAUDE.md`.
- **Aceite:** teste do deploy 20/20; README e `CLAUDE.md` explicam estrutura, deploy e como editar.
- **Prompt para o Claude Code:**
```
No fuseagencia, aplique o patch do commit local 250a52d do piloto: em deploy/deploy.sh, unset da variável da imagem antes do docker compose, up com erro leva à volta, a volta confere a resposta da versão anterior, e images.env só muda depois do pull; adicione o teste com docker e curl falsos num job test antes do build no .github/workflows/deploy.yml. Depois crie README.md e CLAUDE.md em português: o site é estático em nginx, o que vai para a imagem (veja .dockerignore), como o deploy funciona, que push na main publica, onde ficam textos, imagens e a pasta brand/. Rode shellcheck e o teste.
```

### Tarefa 2: robots, sitemap e imagem de compartilhamento
- **Fecha:** SA-003, SA-004. **Arquivos:** `robots.txt`, `sitemap.xml`, `assets/img/og-fuse.jpg` (novo), `index.html`, `Dockerfile`, `.dockerignore`.
- **Aceite:** `/robots.txt` e `/sitemap.xml` respondem; `og:image` aponta para imagem 1200x630; os arquivos entram na imagem.
- **Prompt para o Claude Code:**
```
No fuseagencia, crie robots.txt (permite tudo e aponta para https://fuseagencia.com.br/sitemap.xml) e sitemap.xml com / e /privacidade.html. Inclua os dois no Dockerfile e no .dockerignore. Gere uma imagem de compartilhamento 1200x630 em assets/img/og-fuse.jpg a partir do logo em assets/img/logo-horizontal.webp e do emblema, fundo #070b1a, com o lema "Ideias que se transformam em resultados" (se não puder gerar a imagem, crie um SVG e me diga como converter). Atualize og:image, og:image:width, og:image:height e adicione twitter:card summary_large_image no index.html.
```

### Tarefa 3: WhatsApp e formulário
- **Fecha:** SA-005, SA-006, SA-026 (parte), SA-030. **Arquivos:** `index.html`, `assets/css/style.css`, `assets/js/contato.js` (novo), serviço do formulário (proposta: rota no Fuse Control ou contêiner pequeno), `docker/nginx.conf`.
- **Aceite:** botão de WhatsApp com mensagem pronta; formulário com 4 campos, honeypot e limite; envio chega por e-mail; sem JavaScript de terceiros.
- **Prompt para o Claude Code:**
```
No fuseagencia, adicione (1) um botão flutuante de WhatsApp para o número comercial que já está no rodapé do index.html, usando o link wa.me com mensagem pronta "Olá! Vim pelo site da FUSE e quero falar sobre um projeto."; acessível por teclado e com rótulo; (2) um formulário curto na seção Contato (nome, WhatsApp, tipo de projeto com opções, orçamento aproximado com faixas), com campo honeypot escondido e mensagem de sucesso. O site é estático: proponha duas opções para receber o formulário (rota POST no Fuse Control enviando e-mail pelo VeloMail, ou um contêiner mínimo ao lado do nginx) e implemente só o front-end com a URL configurável, até eu escolher. Nada de bibliotecas de terceiros. Mostre como ficou no celular.
```

### Tarefa 4: portfólio
- **Fecha:** SA-008, SA-009, SA-010. **Arquivos:** `portfolio/index.html` e `portfolio/<projeto>.html` (ou conteúdo do gerador após a tarefa 5), `assets/img/portfolio/`, `sitemap.xml`.
- **Aceite:** página do portfólio e páginas de caso com problema, solução, resultado, tecnologias e imagem; só projetos aprovados pelo Charles.
- **Prompt para o Claude Code:**
```
No fuseagencia, crie a estrutura do portfólio: /portfolio com cartões e uma página por projeto, no mesmo visual do index.html. Use um arquivo de dados portfolio.json (nome, tipo startup ou cliente, link, problema, solução, resultado, tecnologias, imagem) e gere as páginas a partir dele. Deixe o portfolio.json com 3 exemplos marcados como RASCUNHO e os campos em branco; eu preencho os projetos reais e as autorizações. Não invente resultados nem nomes de clientes. Atualize o menu e o sitemap.
```

### Tarefa 5: gerador estático mantendo o visual
- **Fecha:** SA-032, SA-019, SA-018. **Arquivos:** `src/` (páginas e modelos), `package.json`, `Dockerfile` (etapa de build), `.github/workflows/deploy.yml`.
- **Aceite:** o build gera `index.html` visualmente igual ao atual; contêiner final continua nginx; títulos únicos por página com teste.
- **Prompt para o Claude Code:**
```
No fuseagencia, migre o site para um gerador estático (prefiro Eleventy pela simplicidade; me diga se Astro for melhor e por quê) sem mudar o visual. Crie modelos de cabeçalho, rodapé e menu, mova index.html e privacidade.html para páginas do gerador, e deixe o portfólio da tarefa anterior funcionando. O Dockerfile ganha uma etapa de build em Node e a imagem final continua nginx com docker/nginx.conf. Adicione um teste que falha se duas páginas tiverem o mesmo <title> ou a mesma description. Compare o HTML gerado da página inicial com o atual e me mostre as diferenças. Peça confirmação antes de instalar dependências.
```

### Tarefa 6: desempenho, acessibilidade e fontes locais
- **Fecha:** SA-021, SA-022, SA-023. **Arquivos:** modelos do gerador, `assets/fonts/` (novo), `assets/css/style.css`.
- **Aceite:** nenhuma requisição a `fonts.googleapis.com`; Lighthouse no celular: Desempenho acima de 90, Acessibilidade acima de 95.
- **Prompt para o Claude Code:**
```
No fuseagencia, (1) sirva as fontes Sora e Caveat do próprio site em woff2 (licença OFL; baixe só os pesos usados: Sora 400, 600, 700, 800 e Caveat 500) com font-display swap; (2) coloque width e height em todas as imagens, fetchpriority="high" na imagem principal e loading="lazy" nas de baixo; (3) revise contraste, foco visível e textos alternativos (imagens decorativas com alt vazio e aria-hidden). Rode o Lighthouse em modo celular e me mostre as notas antes e depois.
```

### Tarefa 7: medição com consentimento e política atualizada
- **Fecha:** SA-024, SA-025, SA-026. **Arquivos:** `assets/js/medicao.js` (novo), modelos, página de privacidade.
- **Aceite:** sem consentimento, nenhum script de medição carrega (ou usa-se ferramenta sem cookies, decisão do Charles); eventos de WhatsApp, formulário, telefone e e-mail registrados.
- **Prompt para o Claude Code:**
```
No fuseagencia, implemente medição de conversões respeitando a LGPD. Crie um banner simples de consentimento (aceitar ou recusar, guardado em localStorage) e só carregue a ferramenta de medição depois do aceite; deixe a ferramenta configurável (ID numa variável de build) porque eu ainda vou escolher. Registre quatro eventos: clique no WhatsApp, envio do formulário, clique no telefone, clique no e-mail. Atualize a política de privacidade com um rascunho dessas novidades, marcado para minha revisão.
```

### Tarefa 8: CI de qualidade
- **Fecha:** SA-031, SA-029. **Arquivos:** `.github/workflows/deploy.yml`, `docker/nginx.conf`.
- **Aceite:** job falha com HTML inválido, link interno quebrado ou Lighthouse abaixo da meta; cabeçalhos CSP e HSTS presentes.
- **Prompt para o Claude Code:**
```
No fuseagencia, adicione ao job test do deploy.yml: validação de HTML do site gerado, checagem de links internos quebrados e Lighthouse CI com metas (desempenho 90, acessibilidade 95, SEO 95) no celular. Em docker/nginx.conf, adicione Content-Security-Policy compatível com o site (sem inline se possível) e Strict-Transport-Security; confira no deploy/host-nginx se o host já manda esses cabeçalhos para não duplicar. Teste que confere os cabeçalhos com curl no contêiner local.
```

Tarefas seguintes, uma por PR: SA-012 (uma página de serviço por PR), SA-013, SA-016, SA-017, SA-020, SA-027, SA-028, SA-011, SA-035. Modelo: "No fuseagencia, implemente o item SA-0XX do plano de produto: [melhoria]. Critério: [critério]. Mantenha o visual e rode o CI."

---

## 10. Métricas de sucesso

| Métrica | Hoje | Meta 3 meses | Meta 6 meses |
|---|---|---|---|
| Contatos qualificados por mês (WhatsApp + formulário) | não medido | 10 | 25 |
| Taxa de conversão (contatos por visita) | não medida | 2% | 3% |
| Páginas indexadas no Google | 1 a 2 | 15 | 30 |
| Lighthouse celular (desempenho / acessibilidade / SEO) | não medido | 90 / 95 / 95 | mantém |
| Projetos no portfólio | 0 | 8 | 12 |
| Propostas enviadas que vieram do site | não medido | 3 por mês | 6 por mês |

---

## 11. Riscos, dependências e decisões do Charles

1. Autorizar o envio da correção do deploy.
2. Escolher os projetos do portfólio e obter autorização escrita dos clientes para citá-los.
3. Aprovar os preços "a partir de" e os planos de manutenção.
4. Confirmar os números da casa (projetos entregues, produtos no ar).
5. Escolher a ferramenta de medição e criar as contas (Search Console, Perfil da Empresa no Google).
6. Escolher onde o formulário é recebido (Fuse Control ou serviço próprio) e o e-mail de destino.
7. Decidir o destino do repositório `fuseagencia3`.

**Riscos.** Mostrar no portfólio produto que não está no ar ou que mudou de dono; prometer preço que não se sustenta; formulário virar porta de spam (mitigar com honeypot e limite).

---

## 12. Fontes

Consultadas em 12 e 13/12/2026.

- Cronoshare, quanto custa desenvolver um app (05/01/2026): https://www.cronoshare.com.br/quanto-custa/desenvolver-app
- Clutch, software houses no Brasil: https://clutch.co/br/developers
- GetNinjas, desenvolvedores em Guarapuava: https://www.getninjas.com.br/design-e-tecnologia/aplicativos-para-celular-e-redes-sociais/pr/guarapuava
- GetNinjas, TI em Guarapuava: https://www.getninjas.com.br/design-e-tecnologia/servicos-de-ti/pr/guarapuava
- ABES, mercado de TI 2025 e previsão 2026 (01/04/2026): https://abes.org.br/brasil-mantem-lideranca-em-ti-na-america-latina-cresce-acima-da-expectativa-em-2025-mas-desacelera-ritmo-de-crescimento-neste-ano-e-consolida-nova-fase-do-mercado-aponta-estudo-da-abes/
- Sebrae PR, fatores do orçamento de software sob medida: https://sebraepr.com.br/comunidade/artigo/software-house-fatores-que-influenciam-no-orcamento-de-um-software-sob-medida
- Sebrae, Pulso dos Pequenos Negócios (reportagem de 16/04/2026): https://metropoles.com/brasil/whatsapp-se-consolida-nas-vendas-on-line-diz-pesquisa-do-sebrae
- RD Station, Panorama 2026, vendas conversacionais: https://www.rdstation.com/pesquisas/panorama-marketing-vendas/edicao-2026/conversas/vendas-conversacionais/
- Dados internos: `27-planos-de-produto/_contexto/fuseagencia.md`, `26-pilots/fuseagencia/REGISTRO.md`, `fuse-control/apps.json`, `fusesite/legacy/fusesite-landing/src/pages/Index.tsx`, código no commit 3e8ed8e.
