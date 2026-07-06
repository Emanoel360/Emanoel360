CREATE TABLE vendas (
	id_vendas SERIAL PRIMARY KEY, 
	nome_produto VARCHAR(150) NOT NULL,
	valor DECIMAL(10,2)
);

INSERT INTO vendas (nome_produto, valor)
VALUES ('Chinelo', 49.90),
('Cuscuz', 3.19),
('Feijão', 5.00),
('Pasta de Dente', 6.59),
('Proteção', 0.90);

SELECT *
FROM vendas;

SELECT COUNT (*)
FROM vendas;

SELECT MAX (valor), MIN (valor), AVG (valor)
FROM vendas;

CREATE TABLE treinadores (
	id_treinador SERIAL PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	especialidade VARCHAR(50)
);

CREATE TABLE alunos (
	matricula SERIAL PRIMARY KEY,
	nome_completo VARCHAR(120) NOT NULL,
	CPF CHAR(11) NOT NULL UNIQUE,
	status BOOLEAN
);

CREATE TABLE treinos_agendados (
	id_agendamento SERIAL PRIMARY KEY,
	matricula_aluno INT NOT NULL,
	id_treinador INT NOT NULL,
	data_horario TIMESTAMP NOT NULL,
	FOREIGN KEY (matricula_aluno) REFERENCES alunos (matricula),
	FOREIGN KEY (id_treinador) REFERENCES treinadores (id_treinador)
);

INSERT INTO treinadores (nome, especialidade)
VALUES ('Carlos Henrique', 'Musculação'),
('Fernanda Lima', 'Crossfit'),
('João Victor', 'Funcional'),
('Mariana Alves', 'Pilates'),
('Ricardo Souza', 'Cardio');

INSERT INTO alunos (nome_completo, CPF, status)
VALUES ('Ana Beatriz Costa', '12345678901', TRUE),
('Lucas Ferreira Silva', '23456789012', TRUE),
('Camila Rodrigues', '34567890123', TRUE),
('Pedro Henrique Lima', '45678901234', TRUE),
('Juliana Martins', '56789012345', TRUE);

INSERT INTO treinos_agendados (matricula_aluno, id_treinador, data_horario)
VALUES (1, 2, '2026-05-27 08:00:00'),
(3, 1, '2026-05-27 10:30:00'),
(5, 4, '2026-05-27 18:00:00');

SELECT * 
FROM treinos_agendados;

SELECT * 
FROM alunos;

INSERT INTO treinadores (nome, especialidade)
VALUES ('Wanderson', 'Musculação'),
('Renan', 'Crossfit'),
('Kauan', 'Funcional'),
('Daelison', 'Pilates'),
('Igor', 'Cardio'),
('José Heberton', 'Musculação'),
('Fransuelber', 'Crossfit'),
('Mariana', 'Funcional'),
('Paula', 'Pilates'),
('Emilly', 'Cardio'),
('Diego', 'Musculação'),
('Lionel', 'Crossfit'),
('Sellina', 'Funcional'),
('Mario', 'Pilates'),
('Lucas', 'Cardio');

SELECT *
FROM treinadores;

SELECT *
FROM treinadores
WHERE especialidade = 'Musculação' OR especialidade = 'Crossfit';

SELECT *
FROM treinadores
WHERE especialidade = 'Musculação' OR especialidade = 'Crossfit'
ORDER BY especialidade, nome ASC;

SELECT especialidade, COUNT(especialidade) AS quantidade
FROM treinadores
GROUP BY especialidade
ORDER BY especialidade;

SELECT * FROM treinadores;

INSERT INTO treinadores (nome, especialidade)
VALUES ('Daguia', 'Musculação'),
('Josenildo', 'Crossfit'),
('Jorge', 'Funcional'),
('Abraão', 'Pilates'),
('João', 'Cardio'),
('Messi', 'Musculação'),
('Neymar', 'Crossfit'),
('Jeferson', 'Funcional'),
('Mussoline', 'Pilates'),
('Sebastião', 'Cardio');

SELECT * FROM treinadores;

INSERT INTO alunos (nome_completo, CPF, status)
VALUES 
('Mariana Souza Santos', '67890123456', TRUE),
('Thiago Oliveira Melo', '78901234567', TRUE),
('Beatriz Almeida Cruz', '89012345678', FALSE),
('Gabriel Ribeiro Costa', '90123456789', TRUE),
('Larissa Carvalho Lima', '01234567890', TRUE),
('Felipe Mendes Rocha', '13579246801', FALSE),
('Amanda Tavares Dias', '24680135792', TRUE),
('Rodrigo Fonseca Neto', '35791468025', TRUE),
('Camila Nogueira Paz', '46802579136', TRUE),
('Bruno Cardoso Silva', '57913680247', FALSE),
('Isabela Freitas Rios', '68024791358', TRUE),
('Gustavo Pereira Neves', '79135802469', TRUE),
('Letícia Vieira Sales', '90246813570', TRUE),
('Leonardo Cunha Moraes', '12354678911', FALSE),
('Sofia Barbosa Ramos', '98765432100', TRUE);

SELECT * FROM alunos;

SELECT * FROM treinos_agendados;

INSERT INTO treinos_agendados (matricula_aluno, id_treinador, data_horario)
VALUES 
(2, 3, '2026-05-28 07:00:00'),
(4, 1, '2026-05-28 09:15:00'),
(1, 5, '2026-05-28 14:00:00'),
(6, 2, '2026-05-28 16:30:00'),
(3, 4, '2026-05-29 08:00:00'),
(5, 3, '2026-05-29 11:00:00'),
(7, 1, '2026-05-29 15:30:00'),
(2, 2, '2026-05-29 19:00:00'),
(8, 5, '2026-05-30 06:30:00'),
(4, 4, '2026-05-30 10:00:00'),
(9, 3, '2026-05-30 13:15:00'),
(1, 1, '2026-05-30 17:45:00'),
(10, 2, '2026-06-01 08:30:00'),
(3, 5, '2026-06-01 12:00:00'),
(6, 4, '2026-06-01 15:00:00'),
(5, 1, '2026-06-01 18:30:00'),
(11, 3, '2026-06-02 07:15:00'),
(7, 2, '2026-06-02 09:45:00'),
(2, 5, '2026-06-02 14:30:00'),
(8, 4, '2026-06-02 16:00:00'),
(12, 1, '2026-06-03 08:00:00'),
(4, 3, '2026-06-03 10:30:00'),
(10, 5, '2026-06-03 15:15:00'),
(9, 2, '2026-06-03 19:30:00'),
(13, 4, '2026-06-04 06:00:00'),
(1, 3, '2026-06-04 09:00:00'),
(5, 2, '2026-06-04 13:00:00'),
(11, 1, '2026-06-04 17:00:00'),
(14, 5, '2026-06-05 08:15:00'),
(3, 2, '2026-06-05 11:30:00'),
(7, 4, '2026-06-05 14:45:00'),
(6, 3, '2026-06-05 18:15:00'),
(15, 1, '2026-06-06 07:30:00'),
(2, 4, '2026-06-06 10:00:00'),
(8, 2, '2026-06-06 13:30:00'),
(12, 5, '2026-06-06 16:00:00'),
(16, 3, '2026-06-08 08:00:00'),
(4, 1, '2026-06-08 11:15:00'),
(9, 4, '2026-06-08 15:00:00'),
(13, 2, '2026-06-08 18:45:00'),
(17, 5, '2026-06-09 07:00:00'),
(5, 3, '2026-06-09 09:30:00'),
(10, 1, '2026-06-09 14:00:00'),
(14, 4, '2026-06-09 16:30:00'),
(18, 2, '2026-06-10 08:30:00'),
(1, 5, '2026-06-10 12:00:00'),
(6, 1, '2026-06-10 15:30:00');

SELECT * FROM treinos_agendados;

SELECT t.nome AS treinadores, a.nome_completo AS alunos, d.data_horario
FROM treinos_agendados d
INNER JOIN alunos a
ON matricula = d.matricula_aluno
INNER JOIN treinadores t
ON t.id_treinador = d.id_treinador
WHERE LEFT (nome, 1) = 'M'
ORDER BY treinadores; 

SELECT * FROM treinos_agendados
WHERE data_horario > '2026-06-10' 
-- Não tenho treinos agendados para o dia 30 do mês 6 em diante

SELECT * FROM treinos_agendados
WHERE EXTRACT (DAY FROM data_horario) IN (30, 29, 28)

















