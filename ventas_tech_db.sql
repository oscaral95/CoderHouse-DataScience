--DDL CREAR BASE DE DATOS
CREATE DATABASE Ventas_Tech_DB;

USE Ventas_Tech_DB;

-- CREAR LAS TABLAS
-- Tabla Categoria
CREATE TABLE Categorias(
	id_categoria INT PRIMARY KEY,
	nombre_categoria VARCHAR(50) NOT NULL,
	descripcion VARCHAR(100)
)

-- Tabla Productos
CREATE TABLE Productos(
	id_producto INT PRIMARY KEY,
	nombre_producto VARCHAR(50) NOT NULL,
	id_categoria INT,
	precio DECIMAL(10,2) NOT NULL,
	stock INT DEFAULT 0,
	activo BIT DEFAULT 1,
	FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria)
)

-- Tabla Clientes
CREATE TABLE Clientes(
	id_cliente INT PRIMARY KEY,
	nombre VARCHAR(50) NOT NULL,
	email VARCHAR(100) UNIQUE,
	ciudad VARCHAR(50),
	fecha_registro DATE NOT NULL,
)

-- Tabla Ventas
CREATE TABLE Ventas(
	id_venta INT PRIMARY KEY,
	id_cliente INT,
	id_producto INT,
	cantidad INT NOT NULL,
	precio_unitario DECIMAL(10,2),
	fecha_venta DATE NOT NULL,	
	FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
	FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
)

-- INSERT INTO
-- INSERT INTO Categorias VALUES(1, 'Computacion','Laptops, PCs y monitores')

-- Prueba 1: la misma PK otra vez
-- INSERT INTO Categorias VALUES(1, 'Audio','Auriculares')

-- Prueba 2: Un producto de una categoria que no existe
-- INSERT INTO Productos VALUES(1, 'Laptop Pro 15', 99, 1200.00, 15, 1)

-- Prueba 3: Un producto sin precio
-- INSERT INTO Productos (id_producto, nombre_producto, id_categoria) VALUES(2, 'Mouse', 1)

INSERT INTO Categorias VALUES(2, 'Accesorios','Perifericos y complementos');
INSERT INTO Clientes VALUES(1, 'Maria Lopez', 'maria@mail.com', 'Buenos Aires', '2024-01-05');
INSERT INTO Productos VALUES(1, 'Laptop Pro 15', 1, 1200.00, 15, 1);
INSERT INTO Productos VALUES(2, 'Mouse inalambrico', 2, 28.00, 80, 1);
INSERT INTO Productos VALUES(3, 'Mouse', 2, 12.00, 20, 1);
INSERT INTO Ventas VALUES(1, 1, 1, 2, 1200.00, '2024-03-05');

-- UPDATE --
-- UPDATE SEGURO--

UPDATE Productos SET precio = 1150.00 WHERE id_producto = 1;

-- UPDATE PELIGROSO--

BEGIN TRANSACTION;
UPDATE Productos SET precio = 10.99; -- SIN WHERE

-- SALVACION --
ROLLBACK;
SELECT * FROM Productos;

-- ALTER TABLE --
ALTER TABLE Clientes ADD telefono VARCHAR (20);
SELECT * FROM Clientes;

-- DEFINIR PERMISOS --
GRANT SELECT ON Ventas TO usuario_analista;
REVOKE SELECT ON Ventas FROM usuario_analista;

-- ENTREGABLE 3

-- Motor utilizado: SQL Server (SSMS)
-- Pre-entrega M3: Script SQL para esquema normalizado y datos iniciales (Ventas_Tech_DB)

-- ============================================================================
-- 0. CREACIÓN Y SELECCIÓN DE LA BASE DE DATOS
-- ============================================================================

CREATE DATABASE Ventas_Tech_DB;

USE Ventas_Tech_DB;

-- ============================================================================
-- 1. DROP TABLES (Orden inverso a dependencias para permitir re-ejecución)
-- ============================================================================
DROP TABLE IF EXISTS Ventas;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Categorias;

-- ============================================================================
-- 2. CREATE TABLES (DDL - Primero dimensiones, luego tabla de hechos)
-- ============================================================================

-- Tabla Categorias
CREATE TABLE Categorias (
    id_categoria INT PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL,
    descripcion VARCHAR(200)
);

-- Tabla Clientes
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    ciudad VARCHAR(50),
    fecha_registro DATE NOT NULL
);

-- Tabla Productos
CREATE TABLE Productos (
    id_producto INT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    activo BIT DEFAULT 1,
    FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria)
);

-- Tabla Ventas (Tabla central de hechos)
CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY,
    id_cliente INT,
    id_producto INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    fecha_venta DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

-- ============================================================================
-- 3. INSERT DATA (DML - Carga de los 25 registros iniciales en orden lógico)
-- ============================================================================

-- 3.1 Categorias (4 registros)
INSERT INTO Categorias (id_categoria, nombre_categoria, descripcion) VALUES
(1, 'Computación', 'Laptops, PCs y monitores'),
(2, 'Accesorios', 'Periféricos y complementos'),
(3, 'Audio', 'Auriculares y parlantes'),
(4, 'Almacenamiento', 'Discos y memorias');

-- 3.2 Clientes (5 registros)
INSERT INTO Clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
(1, 'María López', 'maria@mail.com', 'Buenos Aires', '2024-01-05'),
(2, 'Carlos Ruiz', 'carlos@mail.com', 'Córdoba', '2024-01-10'),
(3, 'Ana Gómez', 'ana@mail.com', 'Rosario', '2024-02-01'),
(4, 'Pedro Sanz', 'pedro@mail.com', 'Mendoza', '2024-02-15'),
(5, 'Laura Torres', 'laura@mail.com', 'Tucumán', '2024-03-01');

-- 3.3 Productos (6 registros)
INSERT INTO Productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
(1, 'Laptop Pro 15', 1, 1200.00, 15, 1),
(2, 'Mouse Inalámbrico', 2, 28.00, 80, 1),
(3, 'Monitor 4K 27"', 1, 450.00, 12, 1),
(4, 'Auriculares BT Pro', 3, 120.00, 35, 1),
(5, 'SSD Externo 1TB', 4, 130.00, 18, 1),
(6, 'Teclado Mecánico', 2, 95.00, 40, 1);

-- 3.4 Ventas (10 registros)
INSERT INTO Ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
(1, 1, 1, 2, 1200.00, '2024-03-05'),
(2, 2, 2, 5, 28.00, '2024-03-06'),
(3, 3, 3, 1, 450.00, '2024-03-07'),
(4, 1, 4, 2, 120.00, '2024-03-08'),
(5, 4, 5, 3, 130.00, '2024-03-10'),
(6, 2, 6, 4, 95.00, '2024-03-11'),
(7, 5, 1, 1, 1200.00, '2024-03-12'),
(8, 3, 2, 8, 28.00, '2024-03-13'),
(9, 4, 4, 1, 120.00, '2024-03-14'),
(10, 5, 3, 2, 450.00, '2024-03-15');


-- ============================================================================
-- 4. VALIDACIÓN DE CARGA (Debe devolver 4, 5, 6 y 10 filas respectivamente)
-- ============================================================================
SELECT * FROM Categorias;
SELECT * FROM Clientes;
SELECT * FROM Productos;
SELECT * FROM Ventas;
