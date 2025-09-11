-- ================================================================
-- Question 1 🧑‍💼
-- Objetivo: Obter os nomes, emails e códigos de escritório de todos os empregados
-- Usando INNER JOIN entre employees e offices
-- ================================================================

SELECT 
    e.firstName,   -- Primeiro nome do empregado
    e.lastName,    -- Último nome do empregado
    e.email,       -- Email do empregado
    e.officeCode   -- Código do escritório associado ao empregado
FROM employees e  -- Tabela de empregados (alias 'e')
INNER JOIN offices o  -- Tabela de escritórios (alias 'o')
ON e.officeCode = o.officeCode;  -- Condição de junção: apenas empregados que têm escritório

-- ================================================================
-- Question 2 🛍️
-- Objetivo: Obter os nomes, fornecedores e linhas de produtos
-- Usando LEFT JOIN entre products e productlines
-- ================================================================

SELECT 
    p.productName,    -- Nome do produto
    p.productVendor,  -- Fornecedor do produto
    p.productLine     -- Linha do produto
FROM products p       -- Tabela de produtos (alias 'p')
LEFT JOIN productlines pl  -- Tabela de linhas de produto (alias 'pl')
ON p.productLine = pl.productLine;  -- Condição de junção: mesmo que não exista correspondência, mostra o produto

-- ================================================================
-- Question 3 📦
-- Objetivo: Obter as datas, status e números de clientes dos primeiros 10 pedidos
-- Usando RIGHT JOIN entre customers e orders
-- ================================================================

SELECT 
    o.orderDate,       -- Data do pedido
    o.shippedDate,     -- Data de envio
    o.status,          -- Estado do pedido
    o.customerNumber   -- Número do cliente associado
FROM customers c       -- Tabela de clientes (alias 'c')
RIGHT JOIN orders o    -- Tabela de pedidos (alias 'o')
ON c.customerNumber = o.customerNumber  -- Condição de junção: mostra todos os pedidos, mesmo sem cliente correspondente
ORDER BY o.orderDate   -- Ordena por data do pedido
LIMIT 10;              -- Apenas os 10 primeiros pedidos
