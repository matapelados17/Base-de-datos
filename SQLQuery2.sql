SELECT name, recovery_model_desc
FROM sys.databases;



create database farmacia;
go

use farmacia;
go

create table productos(
productoID int primary key, 
nombre varchar(100), 
precio decimal (10,2)
);

go

insert into productos (productoID,nombre,precio)
values 
(1, 'Paracetamol', 15.50),
(2, 'Ibuprofeno', 22.00),
(3, 'Amoxicilina', 45.00);


create login usuario_lab with password ='1234';
create user usuario_lab for login usuario_lab;


--asignacion de rol de lectura
alter role db_datareader add member usuario_lab;

--tras verificar el error de escritura, asignar permiso
alter role db_datawriter add member usuario_lab;



exec sp_helpuser;



backup database farmacia
to disk ='farmacia.bak'



exec sp_help productos;
