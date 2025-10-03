CREATE TABLE REGION (
    id_region NUMBER(4) PRIMARY KEY,
    nombre_region VARCHAR2(255) NOT NULL
);
CREATE TABLE COMUNA (
    id_comuna NUMBER(4) PRIMARY KEY,
    nombre_comuna VARCHAR2(100) NOT NULL,
    cod_region NUMBER(4) NOT NULL,
    CONSTRAINT fk_comuna_region FOREIGN KEY (cod_region) REFERENCES REGION(id_region)
);
CREATE TABLE PROVEEDOR (
    id_proveedor NUMBER(5) PRIMARY KEY,
    nombre_proveedor VARCHAR2(150) NOT NULL,
    rut_proveedor VARCHAR2(10) NOT NULL,
    email VARCHAR2(200),
    direccion VARCHAR2(200),
    cod_comuna NUMBER(4) NOT NULL,
    CONSTRAINT fk_proveedor_comuna FOREIGN KEY (cod_comuna) REFERENCES COMUNA(id_comuna)
);

CREATE TABLE MARCA (
    id_marca NUMBER(3) PRIMARY KEY,
    nombre_marca VARCHAR2(25) NOT NULL
);

CREATE TABLE CATEGORIA (
    id_categoria NUMBER(1) PRIMARY KEY,
    nombre_categoria VARCHAR2(255) NOT NULL
);

CREATE TABLE PRODUCTO (
    id_producto NUMBER(3) PRIMARY KEY,
    nombre_producto VARCHAR2(100) NOT NULL,
    precio_unitario NUMBER NOT NULL,
    precio_nacional CHAR(1) CHECK (precio_nacional IN ('S', 'N')),
    stock_minimo NUMBER(3),
    activo CHAR(1) CHECK (activo IN ('S', 'N')),
    cod_marca NUMBER(3) NOT NULL,
    cod_categoria NUMBER(1) NOT NULL,
    cod_proveedor NUMBER(5) NOT NULL,
    CONSTRAINT fk_producto_marca FOREIGN KEY (cod_marca) REFERENCES MARCA(id_marca),
    CONSTRAINT fk_producto_categoria FOREIGN KEY (cod_categoria) REFERENCES CATEGORIA(id_categoria),
    CONSTRAINT fk_producto_proveedor FOREIGN KEY (cod_proveedor) REFERENCES PROVEEDOR(id_proveedor)
);
CREATE TABLE SALUD (
    id_salud NUMBER(4) PRIMARY KEY,
    nom_salud VARCHAR2(40) NOT NULL
);

CREATE TABLE AFP (
    id_afp NUMBER(3) PRIMARY KEY,
    nom_afp VARCHAR2(255) NOT NULL
);

CREATE TABLE MEDIO_PAGO (
    id_mpago NUMBER(2) PRIMARY KEY,
    nombre_mpago VARCHAR2(50) NOT NULL
);
CREATE TABLE EMPLEADO (
    id_empleado NUMBER(4) PRIMARY KEY,
    rut_empleado VARCHAR2(10) NOT NULL,
    nombre_empleado VARCHAR2(25) NOT NULL,
    apellido_paterno VARCHAR2(25) NOT NULL,
    apellido_materno VARCHAR2(25) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    sueldo_base NUMBER(10) NOT NULL,
    bono_jefatura NUMBER(10),
    activo CHAR(1) CHECK (activo IN ('S', 'N')),
    tipo_empleado VARCHAR2(25) NOT NULL,
    cod_empleado NUMBER(4),
    cod_salud NUMBER(4) NOT NULL,
    cod_afp NUMBER(3) NOT NULL,
    CONSTRAINT fk_empleado_salud FOREIGN KEY (cod_salud) REFERENCES SALUD(id_salud),
    CONSTRAINT fk_empleado_afp FOREIGN KEY (cod_afp) REFERENCES AFP(id_afp),
    CONSTRAINT fk_empleado_empleado FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO(id_empleado)
);
CREATE TABLE ADMINISTRATIVO (
    id_empleado NUMBER(4) PRIMARY KEY,
    CONSTRAINT fk_administrativo_empleado FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE VENDEDOR (
    id_empleado NUMBER(4) PRIMARY KEY,
    comision_venta NUMBER(5,2) NOT NULL,
    CONSTRAINT fk_vendedor_empleado FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
);
CREATE TABLE VENTA (
    id_venta NUMBER(6) PRIMARY KEY,
    fecha_venta DATE NOT NULL,
    total_venta NUMBER(10) NOT NULL,
    cod_mpago NUMBER(2) NOT NULL,
    cod_empleado NUMBER(4) NOT NULL,
    CONSTRAINT fk_venta_mpago FOREIGN KEY (cod_mpago) REFERENCES MEDIO_PAGO(id_mpago),
    CONSTRAINT fk_venta_empleado FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE DETALLE_VENTA (
    cod_venta NUMBER(6) NOT NULL,
    cod_producto NUMBER(3) NOT NULL,
    cantidad NUMBER(6) NOT NULL,
    PRIMARY KEY (cod_venta, cod_producto),
    CONSTRAINT fk_detalle_venta FOREIGN KEY (cod_venta) REFERENCES VENTA(id_venta),
    CONSTRAINT fk_detalle_producto FOREIGN KEY (cod_producto) REFERENCES PRODUCTO(id_producto)
);

CREATE SEQUENCE SEQ_AFP
    START WITH 210
    INCREMENT BY 6
    NOMAXVALUE
    NOCYCLE;
    
CREATE SEQUENCE SEQ_VENTA
    START WITH 5050
    INCREMENT BY 3
    NOMAXVALUE
    NOCYCLE;
    
INSERT INTO REGION (id_region, nombre_region) VALUES (1, 'Región Metropolitana');
INSERT INTO REGION (id_region, nombre_region) VALUES (2, 'Valparaíso');
INSERT INTO REGION (id_region, nombre_region) VALUES (3, 'Biobío');
INSERT INTO REGION (id_region, nombre_region) VALUES (4, 'Los Lagos');


INSERT INTO COMUNA (id_comuna, nombre_comuna, cod_region) VALUES (101, 'Santiago', 1);
INSERT INTO COMUNA (id_comuna, nombre_comuna, cod_region) VALUES (102, 'Providencia', 1);
INSERT INTO COMUNA (id_comuna, nombre_comuna, cod_region) VALUES (201, 'Valparaíso', 2);
INSERT INTO COMUNA (id_comuna, nombre_comuna, cod_region) VALUES (301, 'Concepción', 3);


INSERT INTO MARCA (id_marca, nombre_marca) VALUES (1, 'Coca Cola');
INSERT INTO MARCA (id_marca, nombre_marca) VALUES (2, 'Nestlé');
INSERT INTO MARCA (id_marca, nombre_marca) VALUES (3, 'Unilever');


INSERT INTO CATEGORIA (id_categoria, nombre_categoria) VALUES (1, 'Bebidas');
INSERT INTO CATEGORIA (id_categoria, nombre_categoria) VALUES (2, 'Snacks');
INSERT INTO CATEGORIA (id_categoria, nombre_categoria) VALUES (3, 'Lácteos');


INSERT INTO PROVEEDOR (id_proveedor, nombre_proveedor, rut_proveedor, email, direccion, cod_comuna)
VALUES (10001, 'Distribuidora Central', '76123456-7', 'ventas@distcentral.cl', 'Av. Principal 123', 101);

INSERT INTO PROVEEDOR (id_proveedor, nombre_proveedor, rut_proveedor, email, direccion, cod_comuna)
VALUES (10002, 'Comercial del Sur', '76234567-8', 'contacto@comsur.cl', 'Calle Sur 456', 301);


INSERT INTO PRODUCTO (id_producto, nombre_producto, precio_unitario, precio_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor)
VALUES (101, 'Coca Cola 350ml', 1500, 'S', 50, 'S', 1, 1, 10001);

INSERT INTO PRODUCTO (id_producto, nombre_producto, precio_unitario, precio_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor)
VALUES (102, 'Papas Lays', 2000, 'S', 30, 'S', 2, 2, 10001);

INSERT INTO PRODUCTO (id_producto, nombre_producto, precio_unitario, precio_nacional, stock_minimo, activo, cod_marca, cod_categoria, cod_proveedor)
VALUES (103, 'Leche Soprole 1L', 1200, 'S', 25, 'S', 3, 3, 10002);


INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (11, 'Efectivo');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (12, 'Tarjeta Débito');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (13, 'Tarjeta Crédito');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (14, 'Cheque');

INSERT INTO AFP (id_afp, nom_afp) VALUES (210, 'AFP Habitat');
INSERT INTO AFP (id_afp, nom_afp) VALUES (216, 'AFP Cuprum');
INSERT INTO AFP (id_afp, nom_afp) VALUES (222, 'AFP Provida');
INSERT INTO AFP (id_afp, nom_afp) VALUES (228, 'AFP Planvital');


INSERT INTO SALUD (id_salud, nom_salud) VALUES (1, 'Fonasa');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (2, 'Isapre Colmena');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (3, 'Isapre Banmédica');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (4, 'Isapre Cruz Blanca');


INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (1234, '11111111-1', 'Marcela', 'González', 'Pérez', TO_DATE('15-03-2022', 'DD-MM-YYYY'), 950000, 80000, 'S', 'Administrativo', NULL, 1, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (2, '22222222-2', 'José', 'Muñoz', 'Ramírez', TO_DATE('10-07-2021', 'DD-MM-YYYY'), 900000, 75000, 'S', 'Administrativo', NULL, 2, 216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (3, '33333333-3', 'Verónica', 'Soto', 'Alarcón', TO_DATE('05-01-2020', 'DD-MM-YYYY'), 880000, 70000, 'S', 'Vendedor', NULL, 3, 222);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (4, '44444444-4', 'Luis', 'Reyes', 'Fuentes', TO_DATE('01-04-2023', 'DD-MM-YYYY'), 560000, NULL, 'S', 'Vendedor', NULL, 4, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (5, '55555555-5', 'Claudia', 'Fernández', 'Lagos', TO_DATE('15-04-2023', 'DD-MM-YYYY'), 600000, NULL, 'S', 'Vendedor', NULL, 1, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (6, '66666666-6', 'Carlos', 'Navarro', 'Vega', TO_DATE('01-05-2023', 'DD-MM-YYYY'), 610000, NULL, 'S', 'Administrativo', NULL, 2, 216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (7, '77777777-7', 'Javiera', 'Pino', 'Rojas', TO_DATE('10-05-2023', 'DD-MM-YYYY'), 650000, NULL, 'S', 'Administrativo', NULL, 3, 222);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (8, '88888888-8', 'Diego', 'Mella', 'Contreras', TO_DATE('12-05-2023', 'DD-MM-YYYY'), 620000, NULL, 'S', 'Vendedor', NULL, 4, 228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (9, '99999999-9', 'Fernanda', 'Salas', 'Herrera', TO_DATE('18-05-2023', 'DD-MM-YYYY'), 570000, NULL, 'S', 'Vendedor', NULL, 1, 210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (10, '10101010-0', 'Tomás', 'Vidal', 'Espinoza', TO_DATE('01-06-2023', 'DD-MM-YYYY'), 530000, NULL, 'S', 'Vendedor', NULL, 2, 216);

INSERT INTO VENTA (id_venta, fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (SEQ_VENTA.NEXTVAL, TO_DATE('05-2023', 'MM-YYYY'), 225990, 12, 10);

INSERT INTO VENTA (id_venta, fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (SEQ_VENTA.NEXTVAL, TO_DATE('10-2023', 'MM-YYYY'), 524990, 13, 9);

INSERT INTO VENTA (id_venta, fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (SEQ_VENTA.NEXTVAL, TO_DATE('02-2023', 'MM-YYYY'), 466990, 11, 7);

INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (3, 5.2);  
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (5, 4.8);  
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (7, 5.0);  
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (6, 4.5);  
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (9, 5.3);  
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (10, 4.9);  

INSERT INTO ADMINISTRATIVO (id_empleado) VALUES (3);  
INSERT INTO ADMINISTRATIVO (id_empleado) VALUES (7); 
INSERT INTO ADMINISTRATIVO (id_empleado) VALUES (6); 

INSERT INTO DETALLE_VENTA (cod_venta, cod_producto, cantidad)
VALUES (SEQ_VENTA.CURRVAL, 101, 150)


SELECT
    id_empleado AS "IDENTIFICADOR",
    CONCAT(CONCAT(CONCAT(nombre_empleado, ' '), apellido_paterno), CONCAT(' ', apellido_materno)) AS "NOMBRE COMPLETO",
    sueldo_base AS "SALARIO",
    bono_jefatura AS "BONIFICACION",
    (sueldo_base + bono_jefatura) AS "SALARIO SIMULADO"
FROM EMPLEADO
WHERE activo = 'S'
    AND bono_jefatura IS NOT NULL
ORDER BY (sueldo_base + bono_jefatura) DESC, apellido_paterno DESC;


SELECT
    CONCAT(CONCAT(CONCAT(nombre_empleado, ' '), apellido_paterno), CONCAT(' ', apellido_materno)) AS "EMPLEADO",
    sueldo_base AS "SUELDO",
    44800 AS "POSIBLE AUMENTO",
    (sueldo_base + (sueldo_base * 0.08)) AS "SALARIO SIMULADO"
FROM EMPLEADO
WHERE sueldo_base BETWEEN 550000 AND 800000
ORDER BY sueldo_base ASC;

