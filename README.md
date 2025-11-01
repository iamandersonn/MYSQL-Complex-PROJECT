
 # Sistema de Loja Online - MySQL Avançado

## Descrição
Projeto de exemplo de **banco de dados MySQL avançado**, criado para demonstrar habilidades em modelagem relacional, queries complexas, stored procedures, triggers e views.  
Ideal para mostrar no GitHub a competência em SQL para recrutadores.

## Objetivo / Skills demonstradas
- Modelagem de banco de dados relacional com chaves primárias e estrangeiras
- Criação de **triggers** e **stored procedures**
- Criação de **views** para relatórios
- Consultas avançadas com **JOIN, GROUP BY, HAVING, agregações**
- Projeto pronto para teste local por qualquer pessoa

## Requisitos
- MySQL 5.7+ ou 8.x
- MySQL Workbench (opcional, para visualização das tabelas)
- Terminal ou console MySQL

## Instalação / Como rodar
1. Clone o repositório:
```bash
git clone https://github.com/seu-usuario/mysql-complex-project.git
cd mysql-complex-project


1. Entre no MYSQL
sudo mysql -u root -p

2. Criar Banco de Dados
CREATE DATABASE loja_online;

3. Fazer a importação do script 
mysql -u root -p loja_online < database.sql

4. Fazer uma consulta para testar o banco de dados criado
SELECT * FROM users;
SELECT * FROM user_orders;


5. 
Estrutura do Banco

users → id, nome, email, senha

categories → id, nome

products → id, nome, preço, category_id

orders → id, user_id, data

order_items → id, order_id, product_id, quantidade

Extras:

Trigger → impede pedidos com estoque insuficiente

Stored Procedure → cria pedidos e atualiza estoque automaticamente

View → lista completa de pedidos com usuário e produtos