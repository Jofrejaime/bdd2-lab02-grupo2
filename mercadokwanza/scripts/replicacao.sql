
CHANGE MASTER TO 
  MASTER_HOST='no-luanda', 
  MASTER_USER='root', 
  MASTER_PASSWORD='kwanza2024', 
  MASTER_LOG_FILE='mysql-bin.000001',    -- valor anotado no passo anterior 
  MASTER_LOG_POS=157;                    -- valor anotado no passo anterior 

 
ISPTEC  |  Base de Dados II  |  Lab #02 — BDD Distribuídas  |  Pág. 14 / 35 
INSERT INTO PRODUTO (descricao, categoria, preco, activo) 
VALUES ('Sabão Protex 200g', 'Higiene', 850, 1), 
       ('Arroz Precioso 5kg', 'Alimentação', 3500, 1), 
       ('Pilha AA Energizer x4', 'Electrónica', 1200, 1); 
 -- No Slave (Benguela) — verificar propagação: 
docker exec -it no-benguela mysql -uroot -pkwanza2024 mercadokwanza 
SELECT id, descricao, categoria, preco FROM PRODUTO ORDER BY id DESC LIMIT 5; 