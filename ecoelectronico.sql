-- Active: 1755737509921@@127.0.0.1@3306@ecoelectronico
CREATE DATABASE ecoelectronico; 
USE ecoelectronico; 

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(100),
    email VARCHAR(50) UNIQUE NOT NULL,
    telefono VARCHAR(10)
);
CREATE TABLE Solicitudes (
    id_solicitud INT PRIMARY KEY,
    id_cliente INT,
    fecha_solicitud DATE,
    hora_inicio_programada TIME,
    hora_fin_programada TIME,
    estado_solicitud VARCHAR(20) CHECK (estado_solicitud IN ('Pendiente', 'Completada', 'Cancelada')),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);
CREATE TABLE Articulos_reciclados (
    id_articulo INT PRIMARY KEY,
    id_solicitud INT,
    tipo_producto VARCHAR(100),
    cantidad INT,
    FOREIGN KEY (id_solicitud) REFERENCES Solicitudes(id_solicitud)
)
CREATE TABLE Asignaciones (
    id_asignaciones INT PRIMARY KEY,
    id_solicitud INT,
    id_auto INT,
    fecha_retiro DATE,
    FOREIGN KEY (id_solicitud) REFERENCES Solicitudes(id_solicitud),
    FOREIGN KEY (id_auto) REFERENCES Autos(id_auto)
);
CREATE TABLE Autos (
    id_auto INT PRIMARY KEY,
    placa VARCHAR(6) UNIQUE,
    estado_disponibilidad VARCHAR(20) CHECK (estado_disponibilidad IN ('Disponible', 'En ruta', 'No Disponible'))
);

INSERT INTO Clientes (id_cliente, nombre, direccion, email, telefono) VALUES
(1, 'Ana Torres', 'Calle Los Pinos 101, Santiago', 'ana.torres@ejemplo.com', '912345678'),
(2, 'Juan Castillo', 'Av. Las Condes 500, Providencia', 'j.castillo@ejemplo.com', '987654321'),
(3, 'Sofía Romero', 'Arturo Prat 25, Maipú', 'sofia.romero@ejemplo.com', '998877665'),
(4, 'Carlos Vargas', 'Balmaceda 300, Viña del Mar', 'c.vargas@ejemplo.com', '945678901');

INSERT INTO Solicitudes (id_solicitud, id_cliente, fecha_solicitud, hora_inicio_programada, hora_fin_programada, estado_solicitud) VALUES
(1001, 1,  '2025-09-03', '10:00:00', '12:00:00', 'Pendiente'),
(1002, 2,  '2025-09-02', '14:30:00', '16:00:00', 'Completada'),
(1003, 3,  '2025-09-04', '09:00:00', '11:00:00', 'Pendiente'),
(1004, 4, '2025-09-03', '16:00:00', '17:00:00', 'Cancelada');

INSERT INTO Articulos_reciclados (id_articulo, id_solicitud, tipo_producto, cantidad) VALUES
(2001, 1001, 'Computador de escritorio', 1),
(2002, 1001, 'Teclado', 2),
(2003, 1002, 'Televisor', 2),
(2004, 1002, 'Tablet', 1),
(2005, 1003, 'Impresora', 1);

INSERT INTO Autos (id_auto, placa, estado_disponibilidad) VALUES
(101, 'ABCD12', 'Disponible'),
(102, 'EFGH34', 'En ruta'),
(103, 'IJKL56', 'No disponible'),
(104, 'MNOP78', 'Disponible');

INSERT INTO Asignaciones (id_asignaciones, id_solicitud, id_auto, fecha_retiro) VALUES
(1, 1001, 101, '2025-09-03'),
(2, 1002, 102, '2025-09-05'),
(3, 1003, 101, '2025-09-04'),
(4, 1001, 103, '2025-09-03');