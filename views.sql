CREATE VIEW vw_pedidos AS
SELECT 
    p.pedido_id AS "ID Pedido",
    c.nome AS "Cliente",
    pi.nome AS "Pizza",
    ip.quantidade AS "Qtd",
    ip.valor AS "Valor Unitário",
    (ip.quantidade * ip.valor) AS "Total do Item"
FROM Pedidos p
INNER JOIN Clientes c ON p.cliente_id = c.Cliente_id
INNER JOIN Itens_Pedido ip ON p.pedido_id = ip.pedido_id
INNER JOIN Pizzas pi ON ip.pizza_id = pi.pizza_id
ORDER BY p.pedido_id;

CREATE VIEW vw_pedidos_subtotal AS
SELECT 
    p.pedido_id AS "ID Pedido",
    c.nome AS "Cliente",
    pi.nome AS "Pizza",
    ip.quantidade AS "Qtd",
    ip.valor AS "Valor Unitário",
    (ip.quantidade * ip.valor) AS "Subtotal" 
FROM Pedidos p
INNER JOIN Clientes c ON p.cliente_id = c.Cliente_id
INNER JOIN Itens_Pedido ip ON p.pedido_id = ip.pedido_id
INNER JOIN Pizzas pi ON ip.pizza_id = pi.pizza_id
ORDER BY p.pedido_id;

CREATE VIEW vw_pedidos_total AS
SELECT 
    p.pedido_id AS "ID Pedido",
    c.nome AS "Cliente",
    SUM(ip.quantidade * ip.valor) AS "Valor Total do Pedido"
FROM Pedidos p
INNER JOIN Clientes c ON p.cliente_id = c.Cliente_id
INNER JOIN Itens_Pedido ip ON p.pedido_id = ip.pedido_id
GROUP BY p.pedido_id, c.nome 
ORDER BY p.pedido_id;

SELECT 
    p.pedido_id AS "ID Pedido",
    c.nome AS "Cliente",
    SUM(ip.quantidade) AS "Total de Pizzas" 
FROM Pedidos p
INNER JOIN Clientes c ON p.cliente_id = c.Cliente_id
INNER JOIN Itens_Pedido ip ON p.pedido_id = ip.pedido_id
GROUP BY p.pedido_id, c.nome
ORDER BY p.pedido_id;
