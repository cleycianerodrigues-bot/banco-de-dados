--1. Cria banco de dados--
CREATE DATABASE EscolaDB;

--2. Selecionar o banco--
USE EscolaDB;

--3. Criar a tabela de turma--
CREATE TABLE turma(
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (80) NOT NULL,
turno VARCHAR (10)
);

--4. Criar a tabela de alunos--
CREATE TABLE alunos(
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (80) NOT NULL,
email VARCHAR (100) UNIQUE,
turma_id INT
--criando o relacionamento--
FOREIGN KEY (turma_id) REFERENCES Turmas (id)
);