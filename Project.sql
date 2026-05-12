
CREATE DATABASE project
GO

CREATE TABLE projects(
id				INT				NOT NULL			IDENTITY (10001, 1),
name			VARCHAR(45)		NOT NULL,
description		VARCHAR(45)		NULL,
date			DATE			NOT NULL			CHECK(date > '2014/09/01'),

PRIMARY KEY(id)
)
GO
DROP TABLE users_has_projects
DROP TABLE users
CREATE TABLE users(
id				INT				NOT NULL			IDENTITY (1,1),
name			VARCHAR(45)		NOT NULL,
username		VARCHAR(45)		NOT NULL			UNIQUE,
password		VARCHAR(45)     NOT NULL			DEFAULT '123mudar',
email			VARCHAR(45)		NOT NULL,

PRIMARY KEY(id),
)
GO

CREATE TABLE users_has_projects(
users_id		INT				NOT NULL,
projects_id		INT				NOT NULL,

PRIMARY KEY(users_id, projects_id),
FOREIGN KEY(users_id) REFERENCES users(id),
FOREIGN KEY(projects_id) REFERENCES projects(id)
)
GO

ALTER TABLE users ALTER COLUMN username VARCHAR(10);
ALTER TABLE users ALTER COLUMN password VARCHAR(8);
GO
CONSTRAINT UQ_Users_Username UNIQUE (username)

-- Inserir Projetos+
INSERT INTO projects (name, description, date) VALUES 
('Re-folha', 'Refatoração das Folhas', '2014-09-05'),
('Manutenção PC´s', 'Manutenção PC´s', '2014-09-06'),
('Auditoria', NULL, '2014-09-07');

-- Inserir Usuários
INSERT INTO users (name, username, password, email) VALUES 
('Maria', 'Rh_maria', '123mudar', 'maria@empresa.com'),
('Paulo', 'Ti_paulo', '123@456', 'paulo@empresa.com'),
('Ana', 'Rh_ana', '123mudar', 'ana@empresa.com'),
('Clara', 'Ti_clara', '123mudar', 'clara@empresa.com'),
('Aparecido', 'Rh_apareci', '55@!cido', 'aparecido@empresa.com');

-- Inserir Relacionamentos
INSERT INTO users_has_projects (users_id, projects_id) VALUES 
(1, 10001),
(5, 10001),
(3, 10003),
(4, 10002),
(2, 10002);
GO

-- 1. Atraso no projeto de Manutenção
UPDATE projects 
SET date = '2014-09-12' 
WHERE name LIKE 'Manutenção%';

-- 2. Mudar username do Aparecido
UPDATE users 
SET username = 'Rh_cido' 
WHERE name = 'Aparecido';

-- 3. Mudar password da Rh_maria com condição dupla
UPDATE users 
SET password = '888@*' 
WHERE username = 'Rh_maria' AND password = '123mudar';

-- 4. Remover user id 2 do projeto 10002
DELETE FROM users_has_projects 
WHERE users_id = 2 AND projects_id = 10002;
GO

-- 2. Modificações (A ordem correta para não dar erro)

-- Primeiro, removemos a restrição que está travando a coluna
ALTER TABLE users DROP CONSTRAINT UQ_Users_Username;

-- Agora alteramos o tamanho da coluna username
ALTER TABLE users ALTER COLUMN username VARCHAR(10) NOT NULL;

-- Adicionamos a restrição de unicidade de volta
ALTER TABLE users ADD CONSTRAINT UQ_Users_Username UNIQUE (username);

-- Alteramos a senha (geralmente o DEFAULT não trava o ALTER de tamanho, mas se travar, o processo é o mesmo)
ALTER TABLE users ALTER COLUMN password VARCHAR(8) NOT NULL;
GO
