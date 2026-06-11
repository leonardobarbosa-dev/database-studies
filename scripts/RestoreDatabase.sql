-- Descobrir nomes lógicos do backup
RESTORE FILELISTONLY
FROM DISK = '/backup/AdventureWorks2022.bak';


-- Restaurar um banco de dados
RESTORE DATABASE AdventureWorks2022
FROM DISK = '/backup/AdventureWorks2022.bak'
WITH
MOVE 'AdventureWorks2022' TO '/var/opt/mssql/data/AdventureWorks2022.mdf',
MOVE 'AdventureWorks2022_log' TO '/var/opt/mssql/data/AdventureWorks2022_log.ldf',
REPLACE;


-- Lista todos os bancos do SQL Server
SELECT name
FROM sys.databases;