CREATE TABLE CLIENTE (
    idCliente INT PRIMARY KEY,
    RFC VARCHAR(255) UNIQUE,
    cantidadContratada INT NOT NULL,
    estado VARCHAR(255) NOT NULL,
    municipio VARCHAR(255) NOT NULL,
    colonia VARCHAR(255),
    calle VARCHAR(255) NOT NULL,
    codigoPostal VARCHAR(255) NOT NULL,
    barrio VARCHAR(255),
    nombre VARCHAR(30) NOT NULL,
    apellidoPaterno VARCHAR(255) NOT NULL,
    apellidoMaterno VARCHAR(255)
)
CREATE TABLE CONTRATO (
    idContrato INT PRIMARY KEY,
    descripcion VARCHAR(255) NOT NULL,
    cantidadContratada INT NOT NULL,
    idCliente INT,
	FOREIGN KEY (idCLIENTE) REFERENCES EMPLEADO(idCLIENTE)
)
CREATE TABLE MEDIDOR (
    idMedidor INT PRIMARY KEY,
    fechaInicio DATE NOT NULL,
    fechaCorte DATE NOT NULL,
    consumo INT NOT NULL,
    estadoMedidor VARCHAR(255) NOT NULL CHECK (estadoMedidor IN ('B', 'M')),
    idCliente INT,
  	FOREIGN KEY (idEmpleado) REFERENCES EMPLEADO(idEmpleado)
)

CREATE TABLE EMPLEADO (
    idEmpleado INT PRIMARY KEY,
    RFC VARCHAR(255) UNIQUE,
    estado VARCHAR(255) NOT NULL,
    municipio VARCHAR(255) NOT NULL,
    colonia VARCHAR(255),
    calle VARCHAR(255) NOT NULL,
    codigoPostal VARCHAR(255) NOT NULL,
    barrio VARCHAR(255),
    noExterior VARCHAR(255) NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    apellidoPaterno VARCHAR(255) NOT NULL,
    apellidoMaterno VARCHAR(255),
    idEmpleadoSucursal NUMBER
);

CREATE TABLE DIRECTOR (
    idDirector INT PRIMARY KEY,
    idEmpleado INT,
  	FOREIGN KEY (idEmpleado) REFERENCES EMPLEADO(idEmpleado)
);
CREATE TABLE SUCURSAL (
    idSucursal INT PRIMARY KEY,
    estado VARCHAR(255) NOT NULL,
    noExterior INT NOT NULL,
    barrio VARCHAR(255),
    codigoPostal VARCHAR(10) NOT NULL,
    calle VARCHAR(255) NOT NULL,
    municipio VARCHAR(255) NOT NULL,
    colonia VARCHAR(255),
    IdDirector INT,
  	FOREIGN KEY (idDirector) REFERENCES DIRECTOR(idDirector)
);

CREATE TABLE ZONA (
    idZona NUMBER PRIMARY KEY,
    idSucursal NUMBER,
    noZona NUMBER,
    precio NUMBER,
    FOREIGN KEY (idSucursal) REFERENCES SUCURSAL(idSucursal)
);

CREATE TABLE ADMINISTRADOR (
    idAdm INT PRIMARY KEY,
    idEmpleado INT,
    claveSupervisor INT NOT NULL,
  	FOREIGN KEY (idEmpleado) REFERENCES EMPLEADO(idEmpleado)
);

CREATE TABLE ATENCION_CLIENTES (
    idAtenCte INT PRIMARY KEY,
    idEmpleado INT,
  	FOREIGN KEY (idEmpleado) REFERENCES EMPLEADO(idEmpleado)
);
CREATE TABLE MANTENIMIENTO (
    idMante INT PRIMARY KEY,
    idEmpleado INT,
  	FOREIGN KEY (idEmpleado) REFERENCES EMPLEADO(idEmpleado)
);

CREATE TABLE ATENCION_CLIENTES_QUEJAS (
    idQueja INT PRIMARY KEY,
    idCliente INT,
    idAtenCte INT, 
    fAtencion DATE UNIQUE NOT NULL,
  	FOREIGN KEY (idCliente) REFERENCES CLIENTE(idCliente),
  	FOREIGN KEY (idAtenCte) REFERENCES ATENCION_CLIENTES(idAtenCte)
);

CREATE TABLE TELEFONO (
    id_Telefono INT PRIMARY KEY,
    telefono VARCHAR(255) NOT NULL UNIQUE,
    idCliente INT,
  	FOREIGN KEY (idCliente) REFERENCES CLIENTE(idCliente)
);

CREATE TABLE CLIENTE_CONTRATA_CONTRATO (
    idCC INT PRIMARY KEY,
    fecha DATE NOT NULL,
    idCliente INT ,
    idContrato INT,
  	FOREIGN KEY (idContrato) REFERENCES CONTRATO(idContrato),
  	FOREIGN KEY (idCliente) REFERENCES CLIENTE(idCliente)
);

CREATE TABLE EMPLEADO_SUCURSAL (
    idEmpleadoSucursal NUMBER PRIMARY KEY,
    idEmpleado NUMBER,
    idSucursal NUMBER,
    FOREIGN KEY (idEmpleado) REFERENCES EMPLEADO(idEmpleado),
    FOREIGN KEY (idSucursal) REFERENCES SUCURSAL(idSucursal)
);
ALTER TABLE EMPLEADO
ADD CONSTRAINT fk_idEmpleadoSucursal FOREIGN KEY (idEmpleadoSucursal) REFERENCES EMPLEADO_SUCURSAL(idEmpleadoSucursal);

--Inserciones
--Cliente
INSERT ALL
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (2, 'DEF987654321', 200, 'Nuevo Leon', 'Monterrey', 'Centro', 'Calle del Sol', '54321', 'Barrio2', 'Maria', 'Lopez', 'Martinez')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (1, 'ABC123456789', 100, 'Jalisco', 'Guadalajara', 'La Loma', 'Avenida Reforma', '12345', 'Barrio1', 'Juan', 'Hernandez', 'Garcia')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (3, 'GHI567890123', 300, 'Queretaro', 'Queretaro', 'Cimatario', 'Paseo Constituyentes', '67890', 'Barrio3', 'Roberto', 'Gonzolez', 'Sanchez')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (4, 'JKL321098765', 400, 'Ciudad de Mexico', 'Iztapalapa', 'Granjas Estrella', 'Avenida Tlahuac', '98765', 'Barrio4', 'Laura', 'Diaz', 'Ramirez')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (5, 'MNO789012345', 500, 'Puebla', 'Puebla', 'La Paz', 'Boulevard Valsequillo', '23456', 'Barrio5', 'Carlos', 'Mendoza', 'Herrera')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (6, 'PQR543210987', 600, 'Guanajuato', 'Leon', 'Del Valle', 'Calle Miguel Hidalgo', '87654', 'Barrio6', 'Ana', 'Ram rez', 'Perez')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (7, 'STU901234567', 700, 'Veracruz', 'Veracruz', 'Reforma', 'Malecon', '34567', 'Barrio7', 'Jose', 'Fernandez', 'Gutierrez')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (8, 'VWX345678901', 800, 'Yucatan', 'Merida', 'Montes de Am ', 'Calle 60', '45678', 'Barrio8', 'Sofia', 'Martanez', 'Torres')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (9, 'YZA012345678', 900, 'Oaxaca', 'Oaxaca', 'Volcanes', 'Avenida Ju rez', '56789', 'Barrio9', 'Miguel', 'Ortiz', 'Castro')
INTO CLIENTE (idCliente, RFC, cantidadContratada, estado, municipio, colonia, calle, codigoPostal, barrio, nombre, apellidoPaterno, apellidoMaterno) VALUES (10, 'BCD789012345', 1000, 'Sonora', 'Hermosillo', 'Paseo Rio Sonora', 'Bulevar Kino', '78901', 'Barrio10', 'Paula', 'Gomez', 'Lopez')
SELECT * FROM dual;

-- Contrato
INSERT ALL
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (1, 'Contrato de Servicio del cliente 1', 500, 1)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (2, 'Contrato de Servicio del cliente 3', 700, 3)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (3, 'Contrato de Servicio del cliente 2', 300, 2)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (4, 'Contrato de Servicio del cliente 5', 900, 5)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (5, 'Contrato de Servicio del cliente 7', 400, 7)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (6, 'Contrato de Servicio del cliente 4', 600, 4)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (7, 'Contrato de Servicio del cliente 6', 800, 6)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (8, 'Contrato de Servicio del cliente 9', 350, 9)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (9, 'Contrato de Servicio del cliente 8', 450, 8)
INTO CONTRATO (idContrato, descripcion, cantidadContratada, idCliente) VALUES (10, 'Contrato de Servicio del cliente 10', 550, 10)
SELECT * FROM dual;

--Empleado

INSERT ALL
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (1, 'ABC123456789', 'Veracruz', 'Boca del R�o', 'Costa Verde', 'Avenida Veracruz', '12345', 'Playa Linda', '123', 'Santiago', 'Hern�ndez', 'G�mez')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (2, 'DEF987654321', 'Jalisco', 'Guadalajara', 'La Estancia', 'Calle Chapultepec', '54321', 'Zona Real', '456', 'Valeria', 'L�pez', 'Mendoza')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (3, 'GHI567890123', 'Nuevo Le�n', 'San Pedro Garza Garc�a', 'Del Valle', 'Avenida Morones Prieto', '67890', 'Colinas de San Jer�nimo', '789', 'Francisco', 'Gonz�lez', 'S�nchez')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (4, 'JKL321098765', 'M�xico', 'Toluca', 'Colonia Moderna', 'Avenida Venustiano Carranza', '98765', 'La Condesa', '101', 'Ana', 'D�az', 'Ram�rez')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (5, 'MNO789012345', 'Quer�taro', 'Quer�taro', 'Juriquilla', 'Boulevard de la Naci�n', '23456', 'Jurica', '112', 'Ricardo', 'Mart�nez', 'Herrera')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (6, 'PQR543210987', 'Guanajuato', 'Le�n', 'Jardines del Moral', 'Calle Morelos', '87654', 'Jardines del Moral', '131', 'Karla', 'Ram�rez', 'P�rez')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (7, 'STU901234567', 'Puebla', 'Puebla', 'La Paz', 'Boulevard 5 de Mayo', '34567', 'La Paz', '415', 'Gabriel', 'Fern�ndez', 'Guti�rrez')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (8, 'VWX345678901', 'Ciudad de M�xico', 'Tlalpan', 'San Pedro M�rtir', 'Avenida Insurgentes Sur', '45678', 'San Pedro M�rtir', '819', 'Alejandra', 'Mart�nez', 'Torres')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (9, 'YZA012345678', 'Sonora', 'Hermosillo', 'Residencial Los Lagos', 'Boulevard Solidaridad', '56789', 'Residencial Los Lagos', '223', 'Luis', 'Ortiz', 'Castro')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (10, 'BCD789012345', 'Yucat�n', 'M�rida', 'Montes de Am�', 'Calle 50', '78901', 'Montes de Am�', '556', 'Laura', 'G�mez', 'L�pez')
SELECT * FROM dual;

INSERT ALL
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (11, 'XYZ987654321', 'Guanajuato', 'Le�n', 'La Martinica', 'Avenida Guanajuato', '54321', 'Las Hadas', '456', 'Alejandro', 'G�mez', 'Santos')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (12, 'LMN123456789', 'Ciudad de M�xico', 'Azcapotzalco', 'Ampliaci�n Claver�a', 'Calle 22 de Febrero', '67890', 'Claver�a', '789', 'Laura', 'Mart�nez', 'Vargas')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (13, 'OPQ567890123', 'Veracruz', 'Xalapa', 'Lomas Verdes', 'Boulevard �vila Camacho', '87654', 'Lomas Verdes', '101', 'Oscar', 'P�rez', 'Quintana')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (14, 'RST210987654', 'Nuevo Le�n', 'San Nicol�s', 'An�huac', 'Avenida Universidad', '23456', 'An�huac', '112', 'Rebeca', 'S�nchez', 'Torres')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (15, 'UVW765432109', 'Puebla', 'Puebla', 'Amor', 'Calle del Amor', '34567', 'Amor', '415', 'Ulises', 'Vargas', 'Wong')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (16, 'XYZ111223344', 'Jalisco', 'Zapopan', 'La Estrella', 'Avenida de la Estrella', '45678', 'La Estrella', '819', 'Ximena', 'Y��ez', 'Zamora')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (17, 'ABC555444333', 'Oaxaca', 'Oaxaca', 'Reforma', 'Avenida Reforma', '56789', 'Reforma', '223', 'Andr�s', 'Bautista', 'Cruz')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (18, 'DEF999888777', 'Yucat�n', 'M�rida', 'Montecristo', 'Calle 60', '78901', 'Montecristo', '556', 'Diana', 'Estrada', 'Fern�ndez')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (19, 'GHI333222111', 'Quer�taro', 'Quer�taro', 'La Pradera', 'Avenida de la Pradera', '89012', 'La Pradera', '667', 'Gabriel', 'Hern�ndez', 'Iglesias')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (20, 'JKL777666555', 'Sinaloa', 'Culiac�n', 'Las Torres', 'Boulevard Las Torres', '90123', 'Las Torres', '889', 'Jimena', 'Kano', 'L�pez')
SELECT * FROM dual;

INSERT ALL
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (21, 'MNO444333222', 'Guerrero', 'Acapulco', 'Costa Azul', 'Avenida Costa Azul', '12345', 'Costa Azul', '123', 'Mariana', 'N��ez', 'Ortiz')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (22, 'PQR888777666', 'Chihuahua', 'Chihuahua', 'Las Palmas', 'Calle Las Palmas', '54321', 'Las Palmas', '456', 'Pedro', 'Quintero', 'R�os')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (23, 'STU222111000', 'Tabasco', 'Villahermosa', 'Gaviotas', 'Avenida Gaviotas', '67890', 'Gaviotas', '789', 'Sof�a', 'Torres', 'Uribe')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (24, 'VWX666555444', 'Hidalgo', 'Pachuca', 'La Providencia', 'Boulevard La Providencia', '98765', 'La Providencia', '101', 'V�ctor', 'Wong', 'Xavier')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (25, 'YZA000999888', 'Sinaloa', 'Mazatl�n', 'Lomas del Mar', 'Calle Lomas del Mar', '23456', 'Lomas del Mar', '112', 'Yolanda', 'Zamudio', 'Avil�s')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (26, 'BCD444555666', 'Aguascalientes', 'Aguascalientes', 'Bosques del Prado', 'Boulevard Bosques del Prado', '34567', 'Bosques del Prado', '415', 'Bernardo', 'Campos', 'D�az')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (27, 'EFG888999000', 'Sonora', 'Ciudad Obreg�n', 'Las Torres', 'Calle Las Torres', '45678', 'Las Torres', '819', 'Elena', 'Fern�ndez', 'Guzm�n')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (28, 'HIJ222333444', 'Michoac�n', 'Morelia', 'Campestre', 'Avenida Campestre', '56789', 'Campestre', '223', 'H�ctor', 'Iglesias', 'Jim�nez')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (29, 'KLM666777888', 'Tamaulipas', 'Tampico', 'Playa Miramar', 'Calle Playa Miramar', '67890', 'Playa Miramar', '556', 'Karina', 'L�pez', 'Mendoza')
INTO EMPLEADO (idEmpleado, RFC, estado, municipio, colonia, calle, codigoPostal, barrio, noExterior, nombre, apellidoPaterno, apellidoMaterno) VALUES (30, 'NOP000111222', 'Durango', 'Durango', 'Centro', 'Calle 5 de Mayo', '78901', 'Centro', '667', 'N�stor', 'Ortega', 'P�rez')
SELECT * FROM dual;

--Director

INSERT ALL
INTO DIRECTOR (idDirector, idEmpleado) VALUES (1, 21)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (2, 22)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (3, 23)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (4, 24)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (5, 25)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (6, 26)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (7, 27)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (8, 28)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (9, 29)
INTO DIRECTOR (idDirector, idEmpleado) VALUES (10, 30)
SELECT * FROM dual;

--SUCURSAL
INSERT ALL
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (1, 'Jalisco', 123, 'Centro', '44100', 'Avenida Juurez', 'Guadalajara', 'La Paz', 1)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (2, 'Nuevo Le n', 456, 'San Pedro', '66230', 'Calle del Sol', 'Monterrey', 'Del Valle', 2)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (3, 'Queretaro', 789, 'Santiago', '76000', 'Reforma', 'Queretaro', 'Quinta Real', 3)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (4, 'Puebla', 101, 'Angel polis', '72150', 'Paseo de la Reforma', 'Puebla', 'Los Alamos', 4)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (5, 'Ciudad de Mexico', 112, 'Polanco', '11560', 'Masaryk', 'Ciudad de Mexico', 'Polanco', 5)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (6, 'Guanajuato', 131, 'Guanajuato', '36000', 'Miguel Hidalgo', 'Leon', 'Centro', 6)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (7, 'Baja California', 415, 'Zonaeste', '22000', 'Benito Juarez', 'Tijuana', 'Zonaeste', 7)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (8, 'Quintana Roo', 819, 'Zona Hotelera', '77500', 'Kukulcan', 'Cancun', 'Zona Hotelera', 8)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (9, 'Veracruz', 223, 'Boca del Roo', '94299', 'Malecon', 'Veracruz', 'Costa Verde', 9)
INTO SUCURSAL (idSucursal, estado, noExterior, barrio, codigoPostal, calle, municipio, colonia, IdDirector) VALUES (10, 'Oaxaca', 556, 'Centro', '68000', 'Benito Juarez', 'Oaxaca', 'Centro', 10)
SELECT * FROM dual;

--Empleado-Sucursal

INSERT ALL
-- Director 1 en Sucursal 1
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (1, 1, 1)
-- Director 2 en Sucursal 2
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (2, 2, 2)
-- Director 3 en Sucursal 3
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (3, 3, 3)
-- Director 4 en Sucursal 4
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (4, 4, 4)
-- Director 5 en Sucursal 5
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (5, 5, 5)
-- Director 6 en Sucursal 6
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (6, 6, 6)
-- Director 7 en Sucursal 7
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (7, 7, 7)
-- Director 8 en Sucursal 8
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (8, 8, 8)
-- Director 9 en Sucursal 9
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (9, 9, 9)
-- Director 10 en Sucursal 10
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (10, 10, 10)
SELECT * FROM dual;

INSERT ALL
-- Empleados adicionales en Sucursal 1
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (11, 11, 1)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (12, 12, 1)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (13, 13, 1)
-- Empleados adicionales en Sucursal 2
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (14, 14, 2)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (15, 15, 2)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (16, 16, 2)
-- Empleados adicionales en Sucursal 3
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (17, 17, 3)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (18, 18, 3)
-- Empleados adicionales en Sucursal 4
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (19, 19, 4)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (20, 20, 4)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (21, 21, 4)
-- Empleados adicionales en Sucursal 5
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (22, 22, 5)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (23, 23, 5)
-- Empleados adicionales en Sucursal 6
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (24, 24, 6)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (25, 25, 6)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (26, 26, 6)
-- Empleados adicionales en Sucursal 7
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (27, 27, 7)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (28, 28, 7)
-- Empleados adicionales en Sucursal 8
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (29, 29, 8)
INTO EMPLEADO_SUCURSAL (idEmpleadoSucursal, idEmpleado, idSucursal) VALUES (30, 30, 8)
SELECT * FROM dual;

--ZONA

INSERT ALL
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (1, 1, 1, 40.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (2, 1, 2, 50.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (3, 2, 2, 60.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (4, 2, 1, 70.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (5, 3, 1, 70.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (6, 3, 2, 75.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (7, 4, 1, 80.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (8, 5, 1, 80.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (9, 5, 2, 95.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (10, 5, 3, 90.00)
SELECT * FROM dual;

INSERT ALL
-- Sucursal 6
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (11, 6, 1, 45.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (12, 6, 2, 55.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (13, 6, 3, 65.00)
-- Sucursal 7
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (14, 7, 1, 70.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (15, 7, 2, 80.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (16, 7, 3, 90.00)
-- Sucursal 8
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (17, 8, 1, 75.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (18, 8, 2, 85.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (19, 8, 3, 95.00)
-- Sucursal 9
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (20, 9, 1, 60.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (21, 9, 2, 70.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (22, 9, 3, 80.00)
-- Sucursal 10
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (23, 10, 1, 85.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (24, 10, 2, 95.00)
INTO ZONA (idZona, idSucursal, noZona, precio) VALUES (25, 10, 3, 100.00)
SELECT * FROM dual;

--TELEFONO

INSERT ALL
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (1, '1234567890', 1)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (2, '9876543210', 2)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (3, '5678901234', 3)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (4, '0123456789', 4)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (5, '6789012345', 5)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (6, '3456789012', 1)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (7, '8901234567', 2)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (8, '2345678901', 3)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (9, '4567890123', 4)
INTO TELEFONO (id_Telefono, telefono, idCliente) VALUES (10, '7890123456', 5)
SELECT * FROM dual;

--ATENCION_CLIENTES
INSERT ALL
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (101, 11)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (102, 12)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (103, 13)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (104, 14)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (105, 15)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (106, 16)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (107, 17)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (108, 18)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (109, 19)
INTO ATENCION_CLIENTES (idAtenCte, idEmpleado) VALUES (110, 20)
SELECT * FROM dual;

--ATENCION_CLIENTES_QUEJAS
INSERT ALL
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (1, 1, 101, TO_DATE('2023-01-01', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (2, 2, 102, TO_DATE('2023-02-15', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (3, 3, 103, TO_DATE('2023-03-22', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (4, 4, 104, TO_DATE('2023-04-10', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (5, 5, 105, TO_DATE('2023-05-05', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (6, 6, 106, TO_DATE('2023-06-12', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (7, 7, 107, TO_DATE('2023-07-08', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (8, 8, 108, TO_DATE('2023-08-19', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (9, 9, 109, TO_DATE('2023-09-25', 'YYYY-MM-DD'))
INTO ATENCION_CLIENTES_QUEJAS (idQueja, idCliente, idAtenCte, fAtencion) VALUES (10, 10, 110, TO_DATE('2023-10-30', 'YYYY-MM-DD'))
SELECT * FROM dual;

INSERT ALL
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (1, TO_DATE('2023-01-01', 'YYYY-MM-DD'), TO_DATE('2023-01-31', 'YYYY-MM-DD'), 100, 'B', 1)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (2, TO_DATE('2023-02-01', 'YYYY-MM-DD'), TO_DATE('2023-02-28', 'YYYY-MM-DD'), 120, 'M', 2)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (3, TO_DATE('2023-03-01', 'YYYY-MM-DD'), TO_DATE('2023-03-31', 'YYYY-MM-DD'), 90, 'B', 3)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (4, TO_DATE('2023-04-01', 'YYYY-MM-DD'), TO_DATE('2023-04-30', 'YYYY-MM-DD'), 150, 'M', 4)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (5, TO_DATE('2023-05-01', 'YYYY-MM-DD'), TO_DATE('2023-05-31', 'YYYY-MM-DD'), 80, 'B', 5)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (6, TO_DATE('2023-06-01', 'YYYY-MM-DD'), TO_DATE('2023-06-30', 'YYYY-MM-DD'), 110, 'M', 6)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (7, TO_DATE('2023-07-01', 'YYYY-MM-DD'), TO_DATE('2023-07-31', 'YYYY-MM-DD'), 130, 'B', 7)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (8, TO_DATE('2023-08-01', 'YYYY-MM-DD'), TO_DATE('2023-08-31', 'YYYY-MM-DD'), 70, 'M', 8)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (9, TO_DATE('2023-09-01', 'YYYY-MM-DD'), TO_DATE('2023-09-30', 'YYYY-MM-DD'), 140, 'B', 9)
INTO MEDIDOR (idMedidor, fechaInicio, fechaCorte, consumo, estadoMedidor, idCliente)
VALUES (10, TO_DATE('2023-10-01', 'YYYY-MM-DD'), TO_DATE('2023-10-31', 'YYYY-MM-DD'), 100, 'M', 10)
SELECT * FROM dual;

--Consultas

-- 1 Listar todos los contratos con la información correspondiente del cliente:
SELECT CONTRATO.idContrato, CONTRATO.descripcion, CONTRATO.cantidadContratada, CLIENTE.*
FROM CONTRATO
JOIN CLIENTE ON CONTRATO.idCliente = CLIENTE.idCliente;

-- 2 Obtener todas las quejas junto con detalles del cliente y del representante de atención al cliente
SELECT ATENCION_CLIENTES_QUEJAS.idQueja, CLIENTE.*, ATENCION_CLIENTES.*
FROM ATENCION_CLIENTES_QUEJAS
JOIN CLIENTE ON ATENCION_CLIENTES_QUEJAS.idCliente = CLIENTE.idCliente
JOIN ATENCION_CLIENTES ON ATENCION_CLIENTES_QUEJAS.idAtenCte = ATENCION_CLIENTES.idAtenCte;

-- 3 CUANTOS TRABAJADORES HAY POR SUCURSAL
SELECT SUCURSAL.idSucursal, COUNT(EMPLEADO.idEmpleado) AS totalTrabajadores
FROM SUCURSAL
LEFT JOIN EMPLEADO_SUCURSAL ON SUCURSAL.idSucursal = EMPLEADO_SUCURSAL.idSucursal
LEFT JOIN EMPLEADO ON EMPLEADO_SUCURSAL.idEmpleado = EMPLEADO.idEmpleado
GROUP BY SUCURSAL.idSucursal;

-- 4 PRECIOS DE CADA ZONA
SELECT ZONA.idSucursal, ZONA.noZona, ZONA.precio
FROM ZONA;

-- 5 Obtener la información de los clientes que han presentado quejas y la fecha de atención.
SELECT DISTINCT c.nombre, c.apellidoPaterno, acq.fAtencion
FROM CLIENTE
JOIN ATENCION_CLIENTES_QUEJAS acq ON c.idCliente = acq.idCliente;

-- 6 El consumo total de cada cliente y su nombre
SELECT CLIENTE.idCliente, CLIENTE.nombre, MEDIDOR.consumo AS Consumo
FROM CLIENTE
LEFT JOIN MEDIDOR ON CLIENTE.idCliente = MEDIDOR.idCliente;

-- 7 Lista las zonas junto  las sucursales y su respectivo director
SELECT ZONA.*, DIRECTOR.idDirector, EMPLEADO.nombre AS DirectorNombre
FROM ZONA
JOIN SUCURSAL ON ZONA.idSucursal = SUCURSAL.idSucursal
JOIN DIRECTOR ON SUCURSAL.IdDirector = DIRECTOR.idDirector
JOIN EMPLEADO ON DIRECTOR.idEmpleado = EMPLEADO.idEmpleado;

-- 8 Toda la inforrrmación de clientes que tienen un contrato
SELECT CLIENTE.*
FROM CLIENTE
JOIN CONTRATO ON CLIENTE.idCliente = CONTRATO.idCliente;

--  Vistas
--Contratos
CREATE VIEW DetallesContratosClientes AS
SELECT
    C.idContrato,
    C.descripcion AS DescripcionContrato,
    C.cantidadContratada AS CantidadContratada,
    CL.idCliente,
    CL.RFC AS RFCliente,
    CL.nombre AS NombreCliente,
    CL.apellidoPaterno AS ApellidoPaternoCliente,
    CL.apellidoMaterno AS ApellidoMaternoCliente
FROM CONTRATO C
JOIN CLIENTE CL ON C.idCliente = CL.idCliente;

--Roles  de empleados
CREATE VIEW DetallesEmpleadosRoles AS
SELECT
    E.idEmpleado,
    E.RFC AS RFCEmpleado,
    E.nombre AS NombreEmpleado,
    E.apellidoPaterno AS ApellidoPaternoEmpleado,
    E.apellidoMaterno AS ApellidoMaternoEmpleado,
    ES.idEmpleadoSucursal,
    S.idSucursal,
    S.estado AS EstadoSucursal,
    S.municipio AS MunicipioSucursal,
    S.calle AS CalleSucursal,
    S.colonia AS ColoniaSucursal,
    S.noExterior AS NoExteriorSucursal,
    D.idDirector,
    A.idAdm AS idAdministrador,
    AC.idAtenCte AS idAtencionClientes,
    M.idMante AS idMantenimiento
FROM EMPLEADO E
LEFT JOIN EMPLEADO_SUCURSAL ES ON E.idEmpleado = ES.idEmpleado
LEFT JOIN SUCURSAL S ON ES.idSucursal = S.idSucursal
LEFT JOIN DIRECTOR D ON E.idEmpleado = D.idEmpleado
LEFT JOIN ADMINISTRADOR A ON E.idEmpleado = A.idEmpleado
LEFT JOIN ATENCION_CLIENTES AC ON E.idEmpleado = AC.idEmpleado
LEFT JOIN MANTENIMIENTO M ON E.idEmpleado = M.idEmpleado;


--PROCEDIMIENTOS------------------------------------------------------

CREATE OR REPLACE PROCEDURE ACTUALIZAR_COSTO_ZONA(p_idZona IN NUMBER, p_nuevoPrecio IN NUMBER) AS
BEGIN
  UPDATE ZONA
  SET precio = p_nuevoPrecio
  WHERE idZona = p_idZona;

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Costo de la zona actualizado exitosamente.');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Error al actualizar el costo de la zona: ' || SQLERRM);
END ACTUALIZAR_COSTO_ZONA;
/

SET SERVEROUTPUT ON;
BEGIN
  ACTUALIZAR_COSTO_ZONA(1, 60.00);
END;
/

CREATE OR REPLACE PROCEDURE BUSCAR_MEDIDORES_ESTADO(
    estadoMedidor IN VARCHAR2
) AS
BEGIN
    FOR medidor_rec IN (
        SELECT
            M.idMedidor,
            M.estadoMedidor,
            C.idContrato,
            C.descripcion AS contrato_descripcion,
            C.cantidadContratada AS contrato_cantidad,
            CL.idCliente,
            CL.RFC AS cliente_RFC,
            CL.nombre AS cliente_nombre,
            CL.apellidoPaterno AS cliente_apellidoPaterno,
            CL.apellidoMaterno AS cliente_apellidoMaterno
        FROM MEDIDOR M
        JOIN CONTRATO C ON M.idCliente = C.idCliente
        JOIN CLIENTE CL ON M.idCliente = CL.idCliente
        WHERE M.estadoMedidor = estadoMedidor
    ) LOOP
        DBMS_OUTPUT.PUT_LINE('ID Medidor: ' || medidor_rec.idMedidor);
        DBMS_OUTPUT.PUT_LINE('Estado Medidor: ' || medidor_rec.estadoMedidor);
        DBMS_OUTPUT.PUT_LINE('ID Contrato: ' || medidor_rec.idContrato);
        DBMS_OUTPUT.PUT_LINE('Descripción Contrato: ' || medidor_rec.contrato_descripcion);
        DBMS_OUTPUT.PUT_LINE('Cantidad Contratada: ' || medidor_rec.contrato_cantidad);
        DBMS_OUTPUT.PUT_LINE('ID Cliente: ' || medidor_rec.idCliente);
        DBMS_OUTPUT.PUT_LINE('RFC Cliente: ' || medidor_rec.cliente_RFC);
        DBMS_OUTPUT.PUT_LINE('Nombre Cliente: ' || medidor_rec.cliente_nombre);
        DBMS_OUTPUT.PUT_LINE('Apellido Paterno Cliente: ' || medidor_rec.cliente_apellidoPaterno);
        DBMS_OUTPUT.PUT_LINE('Apellido Materno Cliente: ' || medidor_rec.cliente_apellidoMaterno);
        DBMS_OUTPUT.PUT_LINE('-------------------------------------------');
    END LOOP;
END BUSCAR_MEDIDORES_ESTADO;
/

BEGIN
    BUSCAR_MEDIDORES_ESTADO('B');
END;
/

----------------------------------------------------------