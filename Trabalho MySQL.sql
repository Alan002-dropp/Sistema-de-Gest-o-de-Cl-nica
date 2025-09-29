-- Criar e usar o banco
DROP DATABASE IF EXISTS clinica;
CREATE DATABASE clinica;
USE clinica;

-- Desativa as verificações de FK temporariamente
SET FOREIGN_KEY_CHECKS = 0;

-- Garante que tudo seja removido
DROP TABLE IF EXISTS consulta;
DROP TABLE IF EXISTS paciente;
DROP TABLE IF EXISTS medico;
DROP TABLE IF EXISTS exame;
DROP TABLE IF EXISTS procedimento;

-- Ativa novamente
SET FOREIGN_KEY_CHECKS = 1;

-- Tabela: Paciente
CREATE TABLE paciente (
    id_paciente INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15),
    PRIMARY KEY (id_paciente)
) ENGINE=InnoDB;

-- Tabela: Médico
CREATE TABLE medico (
    id_medico INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    crm VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_medico)
) ENGINE=InnoDB;

-- Tabela: Consulta (com foreign keys)
CREATE TABLE consulta (
    id_consulta INT UNSIGNED NOT NULL AUTO_INCREMENT,
    id_paciente INT UNSIGNED NOT NULL,
    id_medico INT UNSIGNED NOT NULL,
    data_consulta DATE NOT NULL,
    PRIMARY KEY (id_consulta),
    FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Tabela: Exame
CREATE TABLE exame (
    id_exame INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(80) NOT NULL,
    resultado TEXT,
    PRIMARY KEY (id_exame)
) ENGINE=InnoDB;

-- Tabela: Procedimento
CREATE TABLE procedimento (
    id_procedimento INT UNSIGNED NOT NULL AUTO_INCREMENT,
    descricao VARCHAR(150) NOT NULL,
    PRIMARY KEY (id_procedimento)
) ENGINE=InnoDB;

