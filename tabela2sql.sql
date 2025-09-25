create database  Estoque;

use  Estoque;

CREATE TABLE Estoque (
    EstoqueID INT AUTO_INCREMENT PRIMARY KEY,
    ProdutoID INT NOT NULL,
    FornecedorID INT NOT NULL,
    Quantidade INT NOT NULL,
    DataEntrada DATE NOT NULL,
    FOREIGN KEY (ProdutoID) REFERENCES Produtos(ProdutoID),
    FOREIGN KEY (FornecedorID) REFERENCES Fornecedores(FornecedorID)
);
-- Inserindo fornecedores
INSERT INTO Fornecedores (NomeFornecedor, Cidade) VALUES
('Tech Distribuidora', 'São Paulo'),
('Gamer Imports', 'Curitiba');

-- Inserindo produtos
INSERT INTO Produtos (NomeProduto, Quantidade, Preco) VALUES
('Notebook Dell Inspiron', 15, 3500.00),
('Headset Gamer HyperX', 50, 350.75);

-- Inserindo entradas de estoque
INSERT INTO Estoque (ProdutoID, FornecedorID, Quantidade, DataEntrada) VALUES
(1, 1, 10, '2025-09-25'),
(2, 2, 20, '2025-09-24');

-- Simulando FULL OUTER JOIN entre Produtos e Estoque
SELECT p.ProdutoID, p.NomeProduto, e.Quantidade, e.DataEntrada
FROM Produtos p
LEFT JOIN Estoque e ON p.ProdutoID = e.ProdutoID
UNION
SELECT p.ProdutoID, p.NomeProduto, e.Quantidade, e.DataEntrada
FROM Produtos p
RIGHT JOIN Estoque e ON p.ProdutoID = e.ProdutoID;
-- Quantidade total de produtos por fornecedor
SELECT f.NomeFornecedor, SUM(e.Quantidade) AS TotalFornecido
FROM Estoque e
INNER JOIN Fornecedores f ON e.FornecedorID = f.FornecedorID
GROUP BY f.NomeFornecedor;
-- Adicionar uma nova coluna de observações ao estoque
ALTER TABLE Estoque ADD COLUMN Observacao VARCHAR(255);


select * from estoque;