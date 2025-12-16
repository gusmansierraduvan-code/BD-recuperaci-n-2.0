
-- parking_project.sql
CREATE DATABASE IF NOT EXISTS parking;
USE parking;

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    documento VARCHAR(20),
    telefono VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE vehiculos (
    id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(10),
    tipo VARCHAR(50),
    marca VARCHAR(50),
    id_usuario INT,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

CREATE TABLE celdas (
    id_celda INT AUTO_INCREMENT PRIMARY KEY,
    numero INT,
    nivel INT,
    estado VARCHAR(20)
);

CREATE TABLE entradas (
    id_entrada INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE,
    hora TIME,
    id_vehiculo INT,
    id_celda INT,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo),
    FOREIGN KEY (id_celda) REFERENCES celdas(id_celda)
);

CREATE TABLE salidas (
    id_salida INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE,
    hora TIME,
    id_vehiculo INT,
    id_celda INT,
    FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo),
    FOREIGN KEY (id_celda) REFERENCES celdas(id_celda)
);

-- INSERTS DE DATOS (REGISTROS REALES)


-- USUARIOS (8)
INSERT INTO usuarios (nombre, documento, telefono, email) VALUES
('Juan Perez','1001','3001111111','juan@mail.com'),
('Maria Gomez','1002','3002222222','maria@mail.com'),
('Carlos Ruiz','1003','3003333333','carlos@mail.com'),
('Ana Torres','1004','3004444444','ana@mail.com'),
('Luis Martinez','1005','3005555555','luis@mail.com'),
('Paula Diaz','1006','3006666666','paula@mail.com'),
('Andres Mora','1007','3007777777','andres@mail.com'),
('Sofia Castro','1008','3008888888','sofia@mail.com');

-- VEHICULOS (10)
INSERT INTO vehiculos (placa, tipo, marca, id_usuario) VALUES
('ABC123','Carro','Mazda',1),
('DEF456','Moto','Yamaha',2),
('GHI789','Carro','Chevrolet',3),
('JKL321','Carro','Toyota',4),
('MNO654','Moto','Honda',5),
('PQR987','Carro','Kia',6),
('STU159','Carro','Nissan',7),
('VWX753','Moto','Suzuki',8),
('YZA852','Carro','Ford',1),
('BCD963','Carro','Hyundai',2);

-- CELDAS (8)
INSERT INTO celdas (numero, nivel, estado) VALUES
(1,1,'Ocupada'),
(2,1,'Ocupada'),
(3,1,'Libre'),
(4,1,'Libre'),
(5,2,'Ocupada'),
(6,2,'Libre'),
(7,2,'Ocupada'),
(8,2,'Libre');

-- ENTRADAS (10)
INSERT INTO entradas (fecha, hora, id_vehiculo, id_celda) VALUES
('2025-12-01','07:30:00',1,1),
('2025-12-01','08:00:00',2,2),
('2025-12-01','08:30:00',3,5),
('2025-12-01','09:00:00',4,7),
('2025-12-02','07:45:00',5,6),
('2025-12-02','08:15:00',6,3),
('2025-12-02','08:45:00',7,4),
('2025-12-02','09:30:00',8,8),
('2025-12-03','07:50:00',9,2),
('2025-12-03','08:20:00',10,1);

-- SALIDAS (8)
INSERT INTO salidas (fecha, hora, id_vehiculo, id_celda) VALUES
('2025-12-01','12:00:00',1,1),
('2025-12-01','12:30:00',2,2),
('2025-12-01','13:00:00',3,5),
('2025-12-01','14:00:00',4,7),
('2025-12-02','11:30:00',5,6),
('2025-12-02','12:00:00',6,3),
('2025-12-02','13:15:00',7,4),
('2025-12-03','11:45:00',9,2);


-- CONSULTAS

-- 1. Ver todos los usuarios
SELECT * FROM usuarios;

-- 2. Vehículos con su propietario
SELECT v.placa, v.tipo, u.nombre
FROM vehiculos v
JOIN usuarios u ON v.id_usuario = u.id_usuario;

-- 3. Entradas al parqueadero
SELECT e.fecha, e.hora, v.placa
FROM entradas e
JOIN vehiculos v ON e.id_vehiculo = v.id_vehiculo;

-- 4. Salidas del parqueadero
SELECT s.fecha, s.hora, v.placa
FROM salidas s
JOIN vehiculos v ON s.id_vehiculo = v.id_vehiculo;

-- 5. Total de entradas por día
SELECT fecha, COUNT(*) AS total
FROM entradas
GROUP BY fecha;
-- 6. Cantidad de vehículos por usuario
SELECT u.nombre, COUNT(v.id_vehiculo) AS total_vehiculos
FROM usuarios u
LEFT JOIN vehiculos v ON u.id_usuario = v.id_usuario
GROUP BY u.nombre;

-- 7. Celdas ocupadas
SELECT * FROM celdas WHERE estado = 'Ocupada';

-- 8. Total de entradas
SELECT COUNT(*) AS total_entradas FROM entradas;

-- 9. Vehículos sin salida registrada
SELECT v.placa
FROM vehiculos v
LEFT JOIN salidas s ON v.id_vehiculo = s.id_vehiculo
WHERE s.id_salida IS NULL;

-- 10. Entradas ordenadas por hora
SELECT * FROM entradas ORDER BY hora;