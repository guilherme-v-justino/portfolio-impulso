-- FinVoice | Como distinguir uma compra, suas parcelas e o pagamento da fatura?
-- Exemplo didático em SQLite com dados fictícios, independente do aplicativo.
-- Execute o arquivo inteiro. A consulta não cria tabelas nem altera dados.
-- Valores inteiros em centavos. A competência da parcela vem da fatura.
WITH
compras(id, data_compra, centavos) AS (
    VALUES (1, '2026-01-20', 30000), (2, '2026-02-02', 5000)
),
parcelas(compra_id, competencia, centavos) AS (
    VALUES (1, '2026-02', 10000), (1, '2026-03', 10000),
           (1, '2026-04', 10000), (2, '2026-02', 5000)
),
pagamentos(data_pagamento, centavos) AS (
    VALUES ('2026-02-10', 15000), ('2026-03-10', 10000)
),
-- Uma linha por evento. Um JOIN entre compra e parcelas repetiria a compra.
eventos(mes, comprado, previsto, pago) AS (
    SELECT substr(data_compra, 1, 7), centavos, 0, 0 FROM compras
    UNION ALL
    SELECT competencia, 0, centavos, 0 FROM parcelas
    UNION ALL
    SELECT substr(data_pagamento, 1, 7), 0, 0, centavos FROM pagamentos
)
SELECT mes,
       SUM(comprado) / 100.0 AS compras_reais,
       SUM(previsto) / 100.0 AS parcelas_reais,
       SUM(pago) / 100.0 AS pagamentos_reais
FROM eventos
GROUP BY mes
ORDER BY mes;

-- Conferência: R$ 350 em compras, R$ 350 em parcelas e R$ 250 já pagos.
-- As colunas respondem a perguntas diferentes. Somá-las inflaria o gasto.
-- O exemplo cobre apenas as duas compras indicadas, sem juros ou saldo anterior.
