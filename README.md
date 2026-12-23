# Portfólio Impulso

Projetos de software desenvolvidos por **Guilherme Vicente Justino**, médico-veterinário e estudante de Ciência de Dados, a partir de necessidades do dia a dia da Impulso Fisioterapia Veterinária, em Curitiba, e de projetos pessoais.

Os projetos seguem em aprimoramento. Este portfólio apresenta esse trabalho por meio de estudos de caso e versões demonstrativas. Os HTMLs publicados usam dados e configurações fictícios para mostrar como as ferramentas funcionam.

**Para explorar por interesse** · [Indicadores em Excel](pequenos-observadores.md) · [Regras de negócio e qualidade de dados](impulso-gestao.md) · [Análise em SQL](#finvoice) · [Qualidade dos dados](#nutrivoice) · [Testar as demonstrações](#como-experimentar-as-demonstrações)

## Projetos de dados

- [Pequenos Observadores](pequenos-observadores.md): organização de 115 registros de 23 estudantes em duas turmas e definição de cinco indicadores em Excel. Estudo de caso sem dados pessoais.
- [Impulso Gestão](impulso-gestao.md): modelagem dos estados de atendimento e regras de disponibilidade de sessões, usando Python e SQLite.
- [FinVoice](#finvoice): exemplo reproduzível de compras, parcelas e fluxo de caixa em SQL.
- [NutriVoice](#nutrivoice): preservação da origem das informações nutricionais e distinção entre registros parciais e consumo zero.

## Projetos da Impulso

| Projeto | O que resolve | Tecnologias | Onde ver |
| --- | --- | --- | --- |
| Site da Impulso e Guia do Tutor | Apresenta os serviços da clínica e reúne conteúdo educativo para tutores. | HTML, CSS, JavaScript, Cloudflare | [Site em produção](https://impulsofisiovet.com.br/) · [Código-fonte](https://github.com/guilherme-v-justino/impulso-site) |
| Impulso Gestão | Reúne agenda, cadastros e atendimento em um aplicativo para Windows, com agenda sincronizada no celular. | Python, Flask, SQLite, JavaScript, Firebase | [Estudo de caso](impulso-gestao.md) |
| NutriVet | Organiza avaliação nutricional, alternativas alimentares e acompanhamento de cães e gatos. | Python, FastAPI, SQLite, JavaScript, ReportLab | [Estudo de caso](nutrivet.md) |
| Gerador de orçamentos | Compara até três opções de tratamento e prepara uma proposta para impressão ou WhatsApp. | HTML, CSS, JavaScript, localStorage | [Versão de demonstração](orcamentos.html) |
| Receituário e requisição de exames | Reaproveita os dados do atendimento e gera um documento imprimível a partir da aba ativa. | HTML, CSS, JavaScript, IndexedDB | [Versão de demonstração](documentos.html) |

## Projetos pessoais

Dois aplicativos em aprimoramento que transformam mensagens do dia a dia em registros estruturados. Nos dois, a pessoa revisa uma prévia antes de salvar.

| Projeto | O que resolve | Tecnologias | Onde ver |
| --- | --- | --- | --- |
| NutriVoice | Facilita o registro de refeições por voz ou texto e o acompanhamento da alimentação ao longo do tempo. | TypeScript, Telegram, Cloudflare Workers, D1, Workers AI | [Estudo de caso](#nutrivoice) |
| FinVoice | Facilita o lançamento de despesas da família e a visualização de faturas e compromissos futuros. | TypeScript, Telegram, Cloudflare Workers, D1, Workers AI | [Estudo de caso](#finvoice) |

### NutriVoice

A ideia foi reduzir o trabalho de registrar uma refeição no celular. Uma mensagem como “duas colheres de arroz e uma concha de feijão” vira uma prévia com alimentos, quantidades estimadas e fontes. O painel privado reúne consumo, evolução do peso e histórico de metas.

O aplicativo usa transcrição de áudio e consulta referências da TACO, do IBGE e do Open Food Facts. O catálogo preserva a origem de cada item. O painel distingue dias completos de dias com registro parcial para que entradas ausentes não sejam tratadas como consumo zero.

### FinVoice

O projeto nasceu para facilitar o registro de despesas por duas pessoas em um painel compartilhado. Uma mensagem como “almoço de R$ 40 no Pix e gasolina de R$ 120 no crédito” gera dois lançamentos para revisão. O painel reúne categorias, cartões, faturas, parcelas e contas recorrentes.

Uma decisão central foi separar o valor da compra na data em que ocorreu, os compromissos de cada mês e os pagamentos efetivamente realizados. Isso permite acompanhar uma compra parcelada sem contar de novo o mesmo gasto quando a fatura é paga.

#### Quanto foi gasto em fevereiro?

No [exemplo em SQL](exemplos/finvoice.sql), uma compra de R$ 300 em janeiro foi dividida em três parcelas a partir de fevereiro. Em fevereiro houve outra compra de R$ 50, cobrada integralmente na mesma fatura. A resposta depende da pergunta.

| Mês | Novas compras | Parcelas na fatura | Pagamentos realizados |
| --- | ---: | ---: | ---: |
| Janeiro | R$ 300 | R$ 0 | R$ 0 |
| Fevereiro | R$ 50 | R$ 150 | R$ 150 |
| Março | R$ 0 | R$ 100 | R$ 100 |
| Abril | R$ 0 | R$ 100 | R$ 0 |

Em fevereiro, foram **R$ 50 em compras novas** e **R$ 150 de saída de caixa**. O pagamento quita a fatura. Contá-lo como outra compra duplicaria despesas.

Para reproduzir a tabela, execute o [arquivo completo](exemplos/finvoice.sql) em SQLite. A consulta usa dados fictícios e pode ser executada em uma base vazia. É uma demonstração independente do código do aplicativo.

## Como experimentar as demonstrações

Baixe o repositório pelo menu **Code → Download ZIP**, extraia os arquivos e abra um dos dois HTMLs no Chrome ou Edge. Use apenas dados fictícios.

- **Orçamentos.** Digite “Marina Exemplo” e “Luna”, adicione uma alternativa e compare os totais por forma de pagamento. Os preços e descontos da demonstração são fictícios.
- **Documentos.** Escolha “Profissional Demo A”, use “Marina Exemplo” como tutora, “Luna” como paciente e preencha um endereço fictício. A aba **Requisição de exames** permite escolher um item e conferir a prévia. Os documentos são marcados como demonstração e os cadastros de teste ficam no navegador.
