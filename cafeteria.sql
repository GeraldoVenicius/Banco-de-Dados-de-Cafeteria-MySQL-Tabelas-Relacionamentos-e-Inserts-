CREATE DATABASE Cafeteria;
USE Cafeteria;

CREATE TABLE Produto (
    id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    nome VARCHAR(155),
    preco DECIMAL(10,2 ),
    categoria VARCHAR(155)
);

CREATE TABLE Cliente(
id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
nome VARCHAR(255),
telefone VARCHAR(20)
);

CREATE TABLE Pedido(
id INT AUTO_INCREMENT NOT NULL PRIMARY KEY, 
id_cliente INT,
data_ DATE,
FOREIGN KEY (id_cliente) REFERENCES Cliente(id)
);

CREATE TABLE Item_Pedido(
id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
id_pedido INT,
id_produto INT,
quantidade INT,

FOREIGN KEY (id_pedido) REFERENCES Pedido (id),
FOREIGN KEY (id_produto) REFERENCES Produto(id)
);

CREATE TABLE Funcionario(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nome VARCHAR(255),
cargo VARCHAR(100)
);

USE Cafeteria;

INSERT INTO Produto (nome, preco, categoria) VALUES
('cafe com leite', 2.50, 'cafés'),
('cafe preto', 2.50, 'cafés'),
('Brownie', 4.00, 'Doces');

INSERT INTO Cliente (nome, telefone) VALUES
('Geraldo', '81932850671'),
('Vinicius', '81923980674'),
('Maria', '81920789641');

INSERT INTO Pedido (id_cliente, data_) VALUES
(2, '2025-11-06'), /* vinicius */ 
(3, '2025-11-05'), /* maria */
(1, '2025-11-04'); /* geraldo */

INSERT INTO Item_Pedido (id_pedido, id_produto, quantidade) VALUES
(1, 1, 2),
(2, 3, 2),
(3, 2, 1);

INSERT INTO Funcionario (nome, cargo) VALUES
('Julio', 'Atendente'),
('Ana', 'caixa'),
('Kauana', 'gerente');