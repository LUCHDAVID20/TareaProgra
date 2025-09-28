-- Crear la base de datos
CREATE DATABASE empresa_bd;
USE empresa_bd;

-- =============================
-- TABLA DE PUESTOS
-- =============================
CREATE TABLE puesto (
  id_puesto INT AUTO_INCREMENT PRIMARY KEY,
  puesto VARCHAR(100) NOT NULL
);

-- =============================
-- TABLA DE EMPLEADOS
-- =============================
CREATE TABLE empleado (
  id_empleado INT AUTO_INCREMENT PRIMARY KEY,
  nombres VARCHAR(100) NOT NULL,
  apellidos VARCHAR(100) NOT NULL,
  direccion VARCHAR(150),
  telefono VARCHAR(50),
  dpi VARCHAR(20) UNIQUE,
  genero VARCHAR(10),
  fecha_nacimiento DATE,
  fecha_inicio_labores DATE,
  fecha_ingreso DATE,
  id_puesto INT,
  FOREIGN KEY (id_puesto) REFERENCES puesto(id_puesto)
    ON DELETE SET NULL
    ON UPDATE CASCADE
);

-- =============================
-- TABLA DE CLIENTES
-- =============================
CREATE TABLE cliente (
  id_cliente INT AUTO_INCREMENT PRIMARY KEY,
  nombres VARCHAR(100) NOT NULL,
  apellidos VARCHAR(100) NOT NULL,
  nit VARCHAR(20) UNIQUE,
  genero VARCHAR(10),
  telefono VARCHAR(50),
  correo VARCHAR(100),
  fecha_ingreso DATE
);

-- =============================
-- INSERTS DE PRUEBA
-- =============================

-- Puestos
INSERT INTO puesto (puesto) VALUES 
('Gerente'),
('Administrador'),
('Vendedor'),
('Contador');

-- Empleados
INSERT INTO empleado (nombres, apellidos, direccion, telefono, dpi, genero, fecha_nacimiento, fecha_inicio_labores, fecha_ingreso, id_puesto)
VALUES
('Carlos', 'Ramírez', 'Zona 1', '55551234', '1234567890101', 'M', '1990-05-10', '2020-01-15', NOW(), 1),
('María', 'López', 'Zona 5', '55556789', '2345678901212', 'F', '1995-08-20', '2021-06-01', NOW(), 2);

-- Clientes
INSERT INTO cliente (nombres, apellidos, nit, genero, telefono, correo, fecha_ingreso)
VALUES
('Pedro', 'García', '1234567-8', 'M', '55559876', 'pedro@gmail.com', NOW()),
('Ana', 'Hernández', '9876543-2', 'F', '55551299', 'ana@hotmail.com', NOW());
