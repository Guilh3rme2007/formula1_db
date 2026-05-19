CREATE DATABASE IF NOT EXISTS dbFormula1;
USE dbFormula1;

CREATE TABLE IF NOT EXISTS paises (
    codigo INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS corridas (
    sigla_gp VARCHAR(5) NOT NULL PRIMARY KEY,
    nome_gp VARCHAR(50) NOT NULL,
    cod_pais INT,
    qtd_voltas INT NOT NULL,
    FOREIGN KEY (cod_pais) REFERENCES paises(codigo)
);

CREATE TABLE IF NOT EXISTS equipes (
    sigla VARCHAR(5) NOT NULL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cod_pais INT,
    FOREIGN KEY (cod_pais) REFERENCES paises(codigo)
);

CREATE TABLE IF NOT EXISTS pilotos (
    numero INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    cod_pais INT,
    sigla_equipe VARCHAR(5),
    FOREIGN KEY (cod_pais) REFERENCES paises(codigo),
    FOREIGN KEY (sigla_equipe) REFERENCES equipes(sigla)
);

CREATE TABLE IF NOT EXISTS participantes (
    sigla_gp VARCHAR(5) NOT NULL,
    num_piloto INT NOT NULL,
    posicao_largada INT NOT NULL,
    FOREIGN KEY (sigla_gp) REFERENCES corridas(sigla_gp),
    FOREIGN KEY (num_piloto) REFERENCES pilotos(numero),
    PRIMARY KEY (sigla_gp, num_piloto)
);

INSERT INTO paises (nome) VALUES 
('Brasil'), 
('Itália'),  
('Alemanha'),
('Reino Unido'),
('França'), 
('Suiça'),
('Espanha'),
('Austrália'),
('Japão'),
('Canadá'),
('Finlândia'),
('Áustria'),
('Holanda'),
('Bélgica'),
('Portugal'),
('Argentina'),
('Estados Unidos'),
('México'),
('Emirados Árabes Unidos'),
('Singapura');

INSERT INTO equipes (sigla, nome, cod_pais) VALUES 
('MER', 'Mercedes', 4), 
('FER', 'Ferrari', 2),  
('RED', 'Red Bull Racing', 4),
('MCL', 'McLaren', 4),
('AST', 'Aston Martin', 4), 
('SAU', 'Sauber', 6),
('AUD', 'Audi', 3),
('WIL', 'Williams', 4),
('ALP', 'Alpine', 5),
('HAAS', 'Haas F1 Team', 1),
('ALF', 'Alfa Romeo', 2),
('REN', 'Renault', 5);

INSERT INTO pilotos (nome, cod_pais, sigla_equipe) VALUES
('Ayrton Senna', 1, 'WIL'),
('Michael Schumacher', 3, 'MER'),
('Lewis Hamilton', 4, 'MER'),
('Antonio Giovinazzi', 2, 'ALF'), 
('Jarno Trulli', 2, 'REN'),        
('Giancarlo Fisichella', 2, 'FER'),
('Sebastian Vettel', 3, 'RED'),
('Alain Prost', 5, 'WIL'),        
('Pierre Gasly', 5, 'ALP'),
('Gabriel Bortoleto', 1, 'AUD'),
('Carlos Sainz', 7, 'FER'),
('Felipe Massa', 1, 'WIL'),        
('Rubens Barrichello', 1, 'WIL'),
('Emerson Fittipaldi', 1, 'MCL'),
('Kimi Räikkönen', 11, 'FER');

INSERT INTO corridas (sigla_gp, nome_gp, cod_pais, qtd_voltas) VALUES
('SPO', 'GP de São Paulo (Interlagos)', 1, 71),
('MON', 'GP da Itália (Monza)', 2, 53),
('SIL', 'GP da Grã-Bretanha (Silverstone)', 4, 52),
('SPA', 'GP da Bélgica (Spa-Francorchamps)', 14, 44),
('MTL', 'GP do Canadá (Montreal)', 10, 70);

INSERT INTO participantes (sigla_gp, num_piloto, posicao_largada) VALUES
('SPO', 1, 1),   
('SPO', 12, 3),  
('SPO', 13, 5), 
('SPO', 10, 10), 
('SPO', 3, 2),   
('MON', 2, 1),   
('MON', 6, 6),   
('MON', 15, 4), 
('MON', 4, 12), 
('MON', 7, 2),   
('SIL', 3, 1),   
('SIL', 8, 2),   
('SIL', 1, 3),   
('SIL', 14, 8),  
('SPA', 7, 1),   
('SPA', 2, 2), 
('SPA', 9, 7),  
('SPA', 5, 11),  
('MTL', 11, 1), 
('MTL', 3, 2),   
('MTL', 12, 4);  

SELECT nome 
FROM paises 
WHERE nome LIKE 'B%L';

SELECT nome 
FROM pilotos 
WHERE cod_pais IN (1, 2, 5);

SELECT nome 
FROM pilotos;

SELECT nome_gp AS 'Nome do GP', qtd_voltas AS 'Quantidade de Voltas' 
FROM corridas;

SELECT p.nome AS 'Nome do Piloto', c.nome AS 'País'
FROM pilotos p
JOIN paises c ON p.cod_pais = c.codigo;

ALTER TABLE pilotos ADD COLUMN salario DECIMAL(10, 2);

UPDATE pilotos SET salario = 120000.00 WHERE numero = 1;  
UPDATE pilotos SET salario = 110000.00 WHERE numero = 2;  
UPDATE pilotos SET salario = 150000.00 WHERE numero = 3; 
UPDATE pilotos SET salario = 75000.00 WHERE numero = 4;   
UPDATE pilotos SET salario = 85000.00 WHERE numero = 5;   
UPDATE pilotos SET salario = 95000.00 WHERE numero = 6;   
UPDATE pilotos SET salario = 130000.00 WHERE numero = 7;  
UPDATE pilotos SET salario = 105000.00 WHERE numero = 8;  
UPDATE pilotos SET salario = 80000.00 WHERE numero = 9;   
UPDATE pilotos SET salario = 50000.00 WHERE numero = 10;  
UPDATE pilotos SET salario = 90000.00 WHERE numero = 11;  
UPDATE pilotos SET salario = 98000.00 WHERE numero = 12;  
UPDATE pilotos SET salario = 92000.00 WHERE numero = 13;  
UPDATE pilotos SET salario = 65000.00 WHERE numero = 14;  
UPDATE pilotos SET salario = 115000.00 WHERE numero = 15;

SELECT nome 
FROM pilotos 
WHERE salario BETWEEN 70000 AND 100000;

SELECT cod_pais, AVG(salario) AS media_salarial
FROM pilotos
GROUP BY cod_pais;

SELECT DISTINCT salario
FROM pilotos
ORDER BY salario ASC;