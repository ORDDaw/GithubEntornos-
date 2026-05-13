CREATE DATABASE examen_biblioteca;
USE examen_biblioteca;

CREATE TABLE usuarios (
    id_usuario NUMERIC(10) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    localidad VARCHAR(50),
    saldo_maximo NUMERIC(10,2)
);

CREATE TABLE libros (
    id_libro NUMERIC(10) PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    coste NUMERIC(10,2) NOT NULL
);

CREATE TABLE prestamos (
    id_prestamo NUMERIC(10) PRIMARY KEY,
    fecha_prestamo DATE NOT NULL,
    id_usuario NUMERIC(10),
    CONSTRAINT fk_prestamos_usuarios
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

CREATE TABLE detalle_prestamos (
    id_prestamo NUMERIC(10),
    id_libro NUMERIC(10),
    dias NUMERIC(10) NOT NULL,
    precio_dia NUMERIC(10,2) NOT NULL,
    CONSTRAINT pk_detalle_prestamos PRIMARY KEY (id_prestamo, id_libro),
    CONSTRAINT fk_detalle_prestamos_prestamos
        FOREIGN KEY (id_prestamo) REFERENCES prestamos(id_prestamo),
    CONSTRAINT fk_detalle_prestamos_libros
        FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
);

CREATE TABLE movimientos (
    id_movimiento NUMERIC(10) PRIMARY KEY,
    id_usuario NUMERIC(10),
    fecha DATE NOT NULL,
    importe NUMERIC(10,2) NOT NULL,
    CONSTRAINT fk_movimientos_usuarios
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);


INSERT INTO usuarios (id_usuario, nombre, localidad, saldo_maximo) VALUES
(1, 'Pedro', 'Granada', 200.00);

INSERT INTO usuarios (id_usuario, nombre, localidad, saldo_maximo) VALUES
(2, 'Lucia', 'Madrid', 100.00);

INSERT INTO usuarios (id_usuario, nombre, localidad, saldo_maximo) VALUES
(3, 'Mario', 'Sevilla', 100.00);

INSERT INTO usuarios (id_usuario, nombre, localidad, saldo_maximo) VALUES
(4, 'Ana', 'Granada', 500.00);

INSERT INTO usuarios (id_usuario, nombre, localidad, saldo_maximo) VALUES
(5, 'Luis', 'Valencia', 300.00);


INSERT INTO libros (id_libro, titulo, coste) VALUES
(10, 'Libro A', 10.00);

INSERT INTO libros (id_libro, titulo, coste) VALUES
(11, 'Libro B', 20.00);

INSERT INTO libros (id_libro, titulo, coste) VALUES
(12, 'Libro C', 30.00);

INSERT INTO libros (id_libro, titulo, coste) VALUES
(13, 'Libro D', 40.00);

INSERT INTO libros (id_libro, titulo, coste) VALUES
(14, 'Libro E', 50.00);


INSERT INTO prestamos (id_prestamo, fecha_prestamo, id_usuario) VALUES
(1, DATE '2008-12-01', 1);

INSERT INTO prestamos (id_prestamo, fecha_prestamo, id_usuario) VALUES
(2, DATE '2009-02-01', 2);

INSERT INTO prestamos (id_prestamo, fecha_prestamo, id_usuario) VALUES
(3, DATE '2010-05-01', 2);

INSERT INTO prestamos (id_prestamo, fecha_prestamo, id_usuario) VALUES
(4, DATE '2009-06-10', 4);


INSERT INTO detalle_prestamos (id_prestamo, id_libro, dias, precio_dia) VALUES
(1, 10, 3, 10.00);

INSERT INTO detalle_prestamos (id_prestamo, id_libro, dias, precio_dia) VALUES
(1, 11, 2, 20.00);

INSERT INTO detalle_prestamos (id_prestamo, id_libro, dias, precio_dia) VALUES
(2, 12, 1, 30.00);

INSERT INTO detalle_prestamos (id_prestamo, id_libro, dias, precio_dia) VALUES
(3, 10, 2, 10.00);

INSERT INTO detalle_prestamos (id_prestamo, id_libro, dias, precio_dia) VALUES
(4, 11, 1, 20.00);


INSERT INTO movimientos (id_movimiento, id_usuario, fecha, importe) VALUES
(1, 1, DATE '2008-12-05', 50.00);

INSERT INTO movimientos (id_movimiento, id_usuario, fecha, importe) VALUES
(2, 2, DATE '2009-02-10', 40.00);

INSERT INTO movimientos (id_movimiento, id_usuario, fecha, importe) VALUES
(3, 2, DATE '2010-06-01', 60.00);

INSERT INTO movimientos (id_movimiento, id_usuario, fecha, importe) VALUES
(4, 3, DATE '2009-03-01', 30.00);



/*Ej1*/

select * from libros;

update libros
set coste = coste * 1.20 
where id_libro not in (
select id_libro
from detalle_prestamos
);

select * from libros;


/*Ej2*/

select * from movimientos;

delete from movimientos
where id_usuario in (
    select id_usuario
    from usuarios
    where saldo_maximo = (
    select MIN(saldo_maximo) from usuarios)
);

select * from movimientos;

/*Ej3*/

alter table detalle_prestamos 
add column iva int ;

update detalle_prestamos dp 
inner join prestamos p 
on dp.id_prestamo = p.id_prestamo 
set iva = 18 
where p.fecha_prestamo > '2009-01-01';

update detalle_prestamos dp 
inner join prestamos p 
on dp.id_prestamo = p.id_prestamo 
set iva = 21 
where p.fecha_prestamo <= '2009-01-01';

select * from detalle_prestamos;

/*Ej4*/

create table usuarios_backup as 
select * from usuarios 
where localidad = 'Granada';

select * from usuarios_backup;

/*Ej5*/

create table prestamos_clientes as 
select u.id_usuario, u.nombre, u.localidad, (count(p.id_prestamo)) as total_prestamos
from usuarios u 
inner join prestamos p
on u.id_usuario = p.id_usuario
group by u.id_usuario, u.nombre, u.localidad
having total_prestamos >= 2;

select * from prestamos_clientes;








//modificacion de prueba
