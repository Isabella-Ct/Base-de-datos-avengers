CREATE DATABASE IF NOT EXISTS mydb;
USE mydb;
-- CREACIÓN DE TABLAS

CREATE TABLE `persona` (
  `idPERSONA` int NOT NULL AUTO_INCREMENT,
  `primer_nombre` varchar(45) NOT NULL,
  `segundo_nombre` varchar(45) DEFAULT NULL,
  `primer_apellido` varchar(45) DEFAULT NULL,
  `segundo_apellido` varchar(45) NOT NULL,
  `identidad_secreta` varchar(45) DEFAULT NULL,
  `tipo_doc` varchar(45) NOT NULL,
  `num_doc` int unsigned NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `es_civil` enum('Si','No') DEFAULT NULL,
  PRIMARY KEY (`idPERSONA`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb3;

CREATE TABLE `departamento` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre_departamento` varchar(100) NOT NULL,
  `total_personas_afiliadas` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre_departamento_UNIQUE` (`nombre_departamento`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;

CREATE TABLE `enemigo` (
  `id` int NOT NULL,
  `nombre_de_pila` varchar(45) NOT NULL,
  `primer_nombre` varchar(45) NOT NULL,
  `segundo_nombre` varchar(45) DEFAULT NULL,
  `primer_apellido` varchar(45) NOT NULL,
  `segundo_apellido` varchar(45) DEFAULT NULL,
  `ultima_ubicacion` varchar(100) NOT NULL,
  `prision_theRaft` enum('Si','No') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

CREATE TABLE `proveedor_arma` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre_proveedor` varchar(100) DEFAULT NULL,
  `tipo_servicio` varchar(45) DEFAULT NULL,
  `especialidad` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;

CREATE TABLE `grupo_de_trabajo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `tarea_objetivo` text,
  `DEPARTAMENTO_id` int NOT NULL,
  PRIMARY KEY (`id`,`DEPARTAMENTO_id`),
  KEY `fk_GRUPO_DE_TRABAJO_DEPARTAMENTO1` (`DEPARTAMENTO_id`),
  CONSTRAINT `fk_GRUPO_DE_TRABAJO_DEPARTAMENTO1` FOREIGN KEY (`DEPARTAMENTO_id`) REFERENCES `departamento` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;


CREATE TABLE `miembro` (
  `id` int NOT NULL,
  `estado` enum('Activo','Inactivo','Muerto en acción') NOT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL,
  `tipo_aumentado` enum('Biologico','Artificial','Mutante') DEFAULT NULL,
  `descripcion_habilidad` text,
  `tipo_miembro` enum('Principal','Civil','Militar') NOT NULL,
  `horas_mision` int DEFAULT NULL,
  `misiones_asignadas` int DEFAULT NULL,
  `GRUPO_DE_TRABAJO_id` int NOT NULL,
  `PERSONA_idPERSONA` int NOT NULL,
  `asignado_a_mision` enum('Si','No') DEFAULT NULL,
  `es_aumentado` enum('Si','No') DEFAULT NULL,
  PRIMARY KEY (`id`,`GRUPO_DE_TRABAJO_id`,`PERSONA_idPERSONA`),
  KEY `fk_MIEMBRO_GRUPO_DE_TRABAJO1` (`GRUPO_DE_TRABAJO_id`),
  KEY `fk_MIEMBRO_PERSONA1` (`PERSONA_idPERSONA`),
  CONSTRAINT `fk_MIEMBRO_GRUPO_DE_TRABAJO1` FOREIGN KEY (`GRUPO_DE_TRABAJO_id`) REFERENCES `grupo_de_trabajo` (`id`),
  CONSTRAINT `fk_MIEMBRO_PERSONA1` FOREIGN KEY (`PERSONA_idPERSONA`) REFERENCES `persona` (`idPERSONA`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

CREATE TABLE `reporte_amenaza` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fecha_hora` datetime NOT NULL,
  `descripcion` text NOT NULL,
  `evidencia` varchar(255) DEFAULT NULL,
  `latitud` decimal(10,0) NOT NULL,
  `longitud` decimal(10,0) NOT NULL,
  `tipo_amenaza` varchar(45) NOT NULL,
  `prioridad_ia` enum('Baja','Media','Alta') DEFAULT NULL,
  `MIEMBRO_id` int DEFAULT NULL,
  `GRUPO_DE_TRABAJO_id` int NOT NULL,
  `PERSONA_idPERSONA` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `fk_REPORTE_AMENAZA_MIEMBRO1` (`MIEMBRO_id`),
  KEY `fk_REPORTE_AMENAZA_GRUPO_DE_TRABAJO1` (`GRUPO_DE_TRABAJO_id`),
  KEY `fk_REPORTE_AMENAZA_PERSONA1` (`PERSONA_idPERSONA`),
  CONSTRAINT `fk_REPORTE_AMENAZA_GRUPO_DE_TRABAJO1` FOREIGN KEY (`GRUPO_DE_TRABAJO_id`) REFERENCES `grupo_de_trabajo` (`id`),
  CONSTRAINT `fk_REPORTE_AMENAZA_MIEMBRO1` FOREIGN KEY (`MIEMBRO_id`) REFERENCES `miembro` (`id`),
  CONSTRAINT `fk_REPORTE_AMENAZA_PERSONA1` FOREIGN KEY (`PERSONA_idPERSONA`) REFERENCES `persona` (`idPERSONA`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;

CREATE TABLE `inventario_arma` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `modelo` varchar(100) NOT NULL,
  `tipo` varchar(45) NOT NULL,
  `funcion` text NOT NULL,
  `partes_ensamblaje` text NOT NULL,
  `unidades_existentes` int NOT NULL,
  `MIEMBRO_id` int NOT NULL,
  `GRUPO_DE_TRABAJO_id` int NOT NULL,
  `clasificada` enum('Si','No') DEFAULT NULL,
  `es_prototipo` enum('Si','No') DEFAULT NULL,
  `experimental` enum('Si','No') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `fk_INVENTARIO_ARMA_MIEMBRO1` (`MIEMBRO_id`),
  KEY `fk_INVENTARIO_ARMA_GRUPO_DE_TRABAJO1` (`GRUPO_DE_TRABAJO_id`),
  CONSTRAINT `fk_INVENTARIO_ARMA_GRUPO_DE_TRABAJO1` FOREIGN KEY (`GRUPO_DE_TRABAJO_id`) REFERENCES `grupo_de_trabajo` (`id`),
  CONSTRAINT `fk_INVENTARIO_ARMA_MIEMBRO1` FOREIGN KEY (`MIEMBRO_id`) REFERENCES `miembro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;

CREATE TABLE `mision` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre_mision` varchar(45) NOT NULL,
  `objetivo_mision` text NOT NULL,
  `ubicacion_mision` varchar(255) NOT NULL,
  `fecha_inicio` datetime NOT NULL,
  `fecha_finalizacion` datetime DEFAULT NULL,
  `responsable_mision` enum('Miembro Indivual','Grupo') DEFAULT NULL,
  `equipamiento_requerido` text NOT NULL,
  `necesidad_departamento` text,
  `grupos_apoyo` text,
  `total_horas` decimal(10,0) NOT NULL,
  `GRUPO_DE_TRABAJO_id` int DEFAULT NULL,
  `ENEMIGO_id` int DEFAULT NULL,
  `MIEMBRO_id` int DEFAULT NULL,
  `REPORTE_AMENAZA_id` int DEFAULT NULL,
  `mision_exitosa` enum('Si','No') DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_MISION_GRUPO_DE_TRABAJO1` (`GRUPO_DE_TRABAJO_id`),
  KEY `fk_MISION_ENEMIGO1` (`ENEMIGO_id`),
  KEY `fk_MISION_MIEMBRO1` (`MIEMBRO_id`),
  KEY `fk_MISION_REPORTE_AMENAZA1` (`REPORTE_AMENAZA_id`),
  CONSTRAINT `fk_MISION_ENEMIGO1` FOREIGN KEY (`ENEMIGO_id`) REFERENCES `enemigo` (`id`),
  CONSTRAINT `fk_MISION_GRUPO_DE_TRABAJO1` FOREIGN KEY (`GRUPO_DE_TRABAJO_id`) REFERENCES `grupo_de_trabajo` (`id`),
  CONSTRAINT `fk_MISION_MIEMBRO1` FOREIGN KEY (`MIEMBRO_id`) REFERENCES `miembro` (`id`),
  CONSTRAINT `fk_MISION_REPORTE_AMENAZA1` FOREIGN KEY (`REPORTE_AMENAZA_id`) REFERENCES `reporte_amenaza` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;


CREATE TABLE `proveedor_arma_has_inventario_arma` (
  `PROVEEDOR_ARMA_id` int NOT NULL,
  `INVENTARIO_ARMA_id` int NOT NULL,
  PRIMARY KEY (`PROVEEDOR_ARMA_id`,`INVENTARIO_ARMA_id`),
  KEY `fk_PROVEEDOR_ARMA_has_INVENTARIO_ARMA_INVENTARIO_ARMA1` (`INVENTARIO_ARMA_id`),
  CONSTRAINT `fk_PROVEEDOR_ARMA_has_INVENTARIO_ARMA_INVENTARIO_ARMA1` FOREIGN KEY (`INVENTARIO_ARMA_id`) REFERENCES `inventario_arma` (`id`),
  CONSTRAINT `fk_PROVEEDOR_ARMA_has_INVENTARIO_ARMA_PROVEEDOR_ARMA1` FOREIGN KEY (`PROVEEDOR_ARMA_id`) REFERENCES `proveedor_arma` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

CREATE TABLE `ataque_enemigo` (
  `id` int NOT NULL,
  `descripcion_ataque` text NOT NULL,
  `fecha_ataque` date DEFAULT NULL,
  `ENEMIGO_id` int NOT NULL,
  PRIMARY KEY (`id`,`ENEMIGO_id`),
  KEY `fk_ATAQUE_ENEMIGO_ENEMIGO1` (`ENEMIGO_id`),
  CONSTRAINT `fk_ATAQUE_ENEMIGO_ENEMIGO1` FOREIGN KEY (`ENEMIGO_id`) REFERENCES `enemigo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

CREATE TABLE `historial_cambio` (
  `idHISTORIAL_CAMBIO` int NOT NULL AUTO_INCREMENT,
  `tipo_cambio` varchar(45) NOT NULL,
  `origen` varchar(45) NOT NULL,
  `destino` varchar(45) DEFAULT NULL,
  `fecha_cambio` datetime DEFAULT NULL,
  `MIEMBRO_id` int NOT NULL,
  PRIMARY KEY (`idHISTORIAL_CAMBIO`,`MIEMBRO_id`),
  KEY `fk_HISTORIAL_CAMBIO_MIEMBRO1` (`MIEMBRO_id`),
  CONSTRAINT `fk_HISTORIAL_CAMBIO_MIEMBRO1` FOREIGN KEY (`MIEMBRO_id`) REFERENCES `miembro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;


-- INSERTS

INSERT INTO persona (idPERSONA, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, identidad_secreta, tipo_doc, num_doc, fecha_nacimiento, es_civil) VALUES
(1, 'Tony', NULL, 'Stark', 'Stark', 'Iron Man', 'Pasaporte', '10001', '1970-05-29', 'No'),
(2, 'Steve', NULL, 'Rogers', 'Rogers', 'Captain America', 'Pasaporte', '10002', '1918-07-04', 'No'),
(3, 'Bruce', NULL, 'Banner', 'Banner', 'Hulk', 'Pasaporte', '10003', '1969-12-18', 'No'),
(4, 'Natasha', NULL, 'Romanoff', 'Romanoff', 'Black Widow', 'Pasaporte', '10004', '1971-01-07', 'No'),
(5, 'Clint', NULL, 'Barton', 'Barton', 'Hawkeye', 'Pasaporte', '10005', '1971-01-07', 'No'),
(6, 'Nick', NULL, 'Fury', 'Fury', NULL, 'Pasaporte', '10006', '1950-07-04', 'No'),
(7, 'Thor', NULL, 'Odinson', 'Odinson', 'Thor', 'Asgard', '10007', '1000-01-01', 'No'),
(8, 'Wanda', NULL, 'Maximoff', 'Maximoff', 'Scarlet Witch', 'Pasaporte', '10008', '1989-02-10', 'No'),
(9, 'Peter', NULL, 'Parker', 'Parker', 'Spider-Man', 'Pasaporte', '10009', '2001-08-10', 'No'),
(10, 'James', NULL, 'Rhodes', 'Rhodes', 'War Machine', 'Pasaporte', '10010', '1968-10-08', 'No'),
(11, 'Carlos', 'Andres', 'Lopez', 'Martinez', NULL, 'CC', '20001', '1990-03-15', 'Si'),
(12, 'Laura', 'Sofia', 'Gomez', 'Ramirez', NULL, 'CC', '20002', '1995-08-21', 'Si'),
(13, 'Miguel', 'Angel', 'Torres', 'Vargas', NULL, 'CC', '20003', '1988-11-10', 'Si'),
(14, 'Sam', NULL, 'Wilson', 'Wilson', 'Falcon', 'Pasaporte', '10011', '1978-09-23', 'No'),
(15, 'Bucky', NULL, 'Barnes', 'Barnes', 'Winter Soldier', 'Pasaporte', '10012', '1917-03-10', 'No'),
(16, 'Vision', NULL, 'Vision', 'Vision', 'Vision', 'Pasaporte', '10013', '2015-05-05', 'No'),
(17, 'Scott', NULL, 'Lang', 'Lang', 'Ant-Man', 'Pasaporte', '10014', '1969-04-02', 'No'),
(18, 'Stephen', NULL, 'Strange', 'Strange', 'Doctor Strange', 'Pasaporte', '10015', '1930-11-18', 'No'),
(19, 'Carol', NULL, 'Danvers', 'Danvers', 'Captain Marvel', 'Pasaporte', '10016', '1965-04-24', 'No');

INSERT INTO departamento (id, nombre_departamento, total_personas_afiliadas) VALUES
(1, 'Seguridad', 25),
(2, 'Logistica y soprte', 20),
(3, 'Inteligencia', 18),
(4, 'Servicios administrativos', 22),
(5, 'Servicios generales', 6);


INSERT INTO enemigo (id, nombre_de_pila, primer_nombre, segundo_nombre, primer_apellido, segundo_apellido, ultima_ubicacion, prision_theRaft) VALUES
(1, 'Thanos', 'Thanos', NULL, 'Titan', NULL, 'Titan', 'No'),
(2, 'Loki', 'Loki', NULL, 'Odinson', NULL, 'Asgard', 'No'),
(3, 'Ultron', 'Ultron', NULL, 'Prime', NULL, 'Sokovia', 'No'),
(4, 'Red Skull', 'Johann', NULL, 'Schimidt', NULL, 'Hydra Base', 'Si'),
(5, 'Kang', 'Nathaniel', NULL, 'Richards', NULL, 'Linea Temporal 616', 'No');

 INSERT INTO proveedor_arma (id, nombre_proveedor, tipo_servicio, especialidad) VALUES
(1, 'Stark Industries', 'Fabricacion de armamento', 'Armaduras tecnologicas'),
(2, 'SHIELD', 'Seguridad e inteligencia', 'Equipos de vigilancia'),
(3, 'Wakanda', 'Desarrollo tecnologico', 'Tecnologia de vibranio'),
(4, 'Pym Technologies', 'Investigacion cientifica', 'Tecnologia cuantica'),
(5, 'Hammer Industries', 'Producción militar', 'Armamento experimental');


INSERT INTO grupo_de_trabajo (id, nombre, tarea_objetivo, DEPARTAMENTO_id) VALUES
(1, 'Avengers Principales', 'Respuesta inmediata a amenazas globales', 1),
(2, 'Unidad de Vigilancia', 'Proteccion de instalaciones y personal', 1),
(3, 'Centro Logistico', 'Gestion de recursos y transporte', 2),
(4, 'Analisis SHIELD', 'Monitoreo y deteccion de amenazas', 3),
(5, 'Administración Avengers', 'Gestion administrativa y financiera', 4),
(6, 'Mantenimiento General', 'Soporte tecnico e infraestructura', 5);


INSERT INTO miembro (id, estado, foto_perfil, tipo_aumentado, descripcion_habilidad, tipo_miembro, horas_mision, misiones_asignadas, GRUPO_DE_TRABAJO_id, PERSONA_idPERSONA, asignado_a_mision, es_aumentado) VALUES
(1, 'Activo', NULL, 'Artificial', 'Armadura Iron Man', 'Principal', 450, 35, 1, 1, 'Si', 'Si'),
(2, 'Activo', NULL, 'Biologico', 'Supersoldado', 'Principal', 400, 30, 1, 2, 'Si', 'Si'),
(3, 'Activo', NULL, 'Biológico', 'Transformacion Hulk', 'Principal', 380, 25, 1, 3, 'Si', 'Si'),
(4, 'Activo', NULL, NULL, 'Espionaje y combate', 'Principal', 320, 28, 1, 4, 'Si', 'No'),
(5, 'Activo', NULL, NULL, 'Tiro de precision', 'Principal', 300, 24, 1, 5, 'Si', 'No'),
(6, 'Activo', NULL, NULL, 'Direccion estrategica', 'Civil', 180, 10, 4, 6, 'No', 'No'),
(7, 'Activo', NULL, 'Biologico', 'Poderes asgardianos', 'Principal', 420, 27, 1, 7, 'Si', 'Si'),
(8, 'Activo', NULL, 'Mutante', 'Manipulación de energía', 'Principal', 350, 20, 1, 8, 'Si', 'Si'),
(9, 'Activo', NULL, NULL, 'Sentido arácnido', 'Principal', 200, 15, 2, 9, 'Si', 'No'),
(10, 'Activo', NULL, 'Artificial', 'Armadura War Machine', 'Militar', 310, 22, 2, 10, 'Si', 'Si'),
(11, 'Activo', NULL, 'Artificial', 'Vuelo y combate con traje Falcon', 'Principal', 240, 18, 1, 14, 'Si', 'Si'),
(12, 'Activo', NULL, 'Biologico', 'Brazo cibernetico y supersoldado', 'Principal', 290, 21, 1, 15, 'Si', 'Si'),
(13, 'Activo', NULL, 'Artificial', 'Manipulacion de densidad y energia', 'Principal', 150, 12, 1, 16, 'Si', 'Si'),
(14, 'Activo', NULL, 'Artificial', 'Cambio de tamaño cuantico', 'Principal', 110, 8, 1, 17, 'Si', 'Si'),
(15, 'Activo', NULL, NULL, 'Artes misticas y magia', 'Principal', 190, 14, 1, 18, 'Si', 'No'),
(16, 'Activo', NULL, 'Biologico', 'Energia cosmica y vuelo', 'Principal', 410, 26, 1, 19, 'Si', 'Si');

INSERT INTO reporte_amenaza (id, fecha_hora, descripcion, evidencia, latitud, longitud, tipo_amenaza, prioridad_ia, MIEMBRO_id, GRUPO_DE_TRABAJO_id, PERSONA_idPERSONA) VALUES
(1, '2026-01-15 08:30:00', 'Actividad sospechosa cerca de una base de Hydra', 'evidencia1.jpg', 10, 20, 'Terrorista', 'Alta', 2, 1, 2),
(2, '2026-02-03 14:20:00', 'Presencia de tecnologia desconocida en la ciudad', 'evidencia2.jpg', 15, 30, 'Tecnologica', 'Media', 2, 1, 2),
(3, '2026-02-18 09:45:00', 'Movimiento inusual de drones en una zona indu...', 'evidencia3.jpg', 25, 40, 'Tecnologica', 'Alta', 4, 1, 4),
(4, '2026-03-12 18:45:00', 'Posible anomalia temporal detectada', 'evidencia4.jpg', 30, 45, 'Temporal', 'Alta', 4, 1, 4),
(5, '2026-04-01 09:10:00', 'Reporte de actividad extraterrestre', 'evidencia5.jpg', 35, 50, 'Extraterrestre', 'Alta', 7, 1, 7),
(6, '2026-04-18 22:15:00', 'Posible amenaza detectada por vigilancia', 'evidencia6.jpg', 40, 55, 'Desconocida', 'Baja', 10, 2, 10);


INSERT INTO inventario_arma (id, nombre, modelo, tipo, funcion, partes_ensamblaje, unidades_existentes, MIEMBRO_id, GRUPO_DE_TRABAJO_id, clasificada, es_prototipo, experimental) VALUES
(1, 'Armadura Mark 85', 'MK-85', 'Armadura', 'Combate avanzado', 'Aleacion y sistemas IA', 1, 1, 1, 'Si', 'No', 'No'),
(2, 'Escudo del Capitan America', 'Vibranium', 'Defensa', 'Proteccion y ataque', 'Vibranio', 1, 2, 1, 'Si', 'No', 'No'),
(3, 'Arca Tactico', 'HW-01', 'Arma', 'Ataque a distancia', 'Fibra reforzada', 2, 5, 1, 'No', 'No', 'No'),
(4, 'Traje Quantum', 'QT-01', 'Equipo', 'Viajes cuanticos', 'Particulas Pym', 1, 3, 4, 'Si', 'Si', 'Si'),
(5, 'Lanza Wakandiana', 'WX-10', 'Arma', 'Combate cuerpo a cuerpo', 'Vibranio', 5, 10, 1, 'No', 'No', 'No'),
(6, 'Drone de Reconocimiento', 'DR-20', 'Equipo', 'Vigilancia', 'Sensores y camaras', 3, 4, 2, 'No', 'No', 'Si'),
(7, 'Armadura Hulkbuster', 'HB-02', 'Armadura', 'Combate contra amenazas de gran fuerza', 'Aleacion reforzada y sistemas IA', 1, 1, 1, 'Si', 'No', 'No'),
(8, 'Guantelete de Energia', 'GE-01', 'Arma', 'Canalizacion de energia avanzada', 'Reactores y aleaciones especiales', 1, 8, 1, 'Si', 'Si', 'Si'),
(9, 'Dron de Ataque', 'DA-15', 'Equipo', 'Apoyo tactico en combate', 'Sensores y armamento ligero', 4, 10, 1, 'No', 'No', 'No'),
(10, 'Traje de Sigilo', 'TS-03', 'Equipo', 'Operaciones encubiertas', 'Material absorbente de senales', 2, 4, 2, 'Si', 'Si', 'No');

INSERT INTO mision (id, nombre_mision, objetivo_mision, ubicacion_mision, fecha_inicio, fecha_finalizacion, responsable_mision, equipamiento_requerido, necesidad_departamento, grupos_apoyo, total_horas, GRUPO_DE_TRABAJO_id, ENEMIGO_id, MIEMBRO_id, REPORTE_AMENAZA_id, mision_exitosa) VALUES
(1, 'Operacion Hydra', 'Investigar actividad de Hydra', 'Nueva York', '2026-01-20 08:00:00', '2026-01-21 20:00:00', 'Grupo', 'Equipo tactico', 'Seguridad', 'Unidad de Vigilancia', 100, 1, 1, 2, 1, 'Si'),
(2, 'Defensa de la ciudad', 'Neutralizar amenaza tecnologica', 'Los Angeles', '2026-02-10 09:00:00', '2026-02-12 18:00:00', 'Grupo', 'Equipos de combate', 'Seguridad', 'Centro Logistico', 500, 1, 3, 4, 2, 'Si'),
(3, 'Anomalia temporal', 'Investigar alteraciones temporales', 'Londres', '2026-03-15 10:00:00', '2026-03-17 15:00:00', 'Grupo', 'Equipo cientifico', 'Inteligencia', 'Analisis SHIELD', 150, 4, 5, 4, 4, 'Si'),
(4, 'Vigilancia espacial', 'Monitorear actividad extraterre...', 'Paris', '2026-04-05 08:00:00', '2026-04-06 22:00:00', 'Grupo', 'Sensores avanzados', 'Inteligencia', NULL, 250, 1, 1, 7, 3, 'No'),
(5, 'Apoyo Operativo', 'Transporte de recursos', 'Nueva York', '2026-05-01 08:00:00', '2026-05-03 18:00:00', 'Grupo', 'Vehiculos y suministros', 'Logistica', NULL, 120, 3, 1, 10, 1, 'Si');


INSERT INTO proveedor_arma_has_inventario_arma (PROVEEDOR_ARMA_id, INVENTARIO_ARMA_id) VALUES
(3, 2),
(1, 3),
(4, 4),
(3, 5),
(5, 6),
(1, 7),
(4, 8),
(5, 9),
(1, 10);

INSERT INTO ataque_enemigo (id, descripcion_ataque, fecha_ataque, ENEMIGO_id) VALUES
(1, 'Loki y el ejercito Chitauri', '2012-05-04', 2),
(2, 'Una inteligencia artifical creada para proteger, decide erradicar a la humanidad','2015-05-02', 3),
(3, 'chasquido de thanos que elimina a la mitad de la tierra', '2018-05-31', 1),
(4, 'Robo del Tesseracto en las instalaciones de SHIELD y escape usando el portal masivo', '2012-05-03', 2);


INSERT INTO historial_cambio(idHISTORIAL_CAMBIO, tipo_cambio, origen, destino, fecha_cambio, MIEMBRO_id) VALUES
(1, 'Estado', 'Activo', 'Retirado', '2025-05-03 14:30:00', 1),
(2, 'Asignación', 'Base de Nueva York', 'Sokovia', '2026-05-01 08:00:00', 2),
(3, 'Estado', 'Activo', 'Retirado', '2025-05-03 14:30:00', 1),
(4, 'Asignación', 'Base de Nueva York', 'Sokovia', '2026-05-01 08:00:00', 2);



-- CONSULTA 1

SELECT d.nombre_departamento, COUNT(m.id) AS cantidad_miembros
FROM departamento d
LEFT JOIN grupo_de_trabajo g ON d.id = g.DEPARTAMENTO_id
LEFT JOIN miembro m ON g.id = m.GRUPO_DE_TRABAJO_id AND m.estado = 'Activo'
GROUP BY d.nombre_departamento
ORDER BY cantidad_miembros DESC;

-- CONSULTA 2


SELECT
nombre_departamento,
SUM(horas_mision) as total_horas
FROM
miembro,
grupo_de_trabajo,
departamento
WHERE
miembro.GRUPO_DE_TRABAJO_id = grupo_de_trabajo.id
AND
grupo_de_trabajo.DEPARTAMENTO_id = departamento.id
AND
es_aumentado = 'Si'
AND
tipo_miembro IN ('Principal','Militar')
GROUP BY
nombre_departamento;


-- CONSULTA 3


SELECT
nombre_proveedor,
COUNT(inventario_arma.id) as cantidad_experimentales
FROM
proveedor_arma,
proveedor_arma_has_inventario_arma,
inventario_arma
WHERE
proveedor_arma.id = proveedor_arma_has_inventario_arma.PROVEEDOR_ARMA_id
AND
inventario_arma.id = proveedor_arma_has_inventario_arma.INVENTARIO_ARMA_id
AND
experimental = 'Si'
GROUP BY
nombre_proveedor
HAVING
COUNT(inventario_arma.id) > 0
ORDER BY
cantidad_experimentales DESC;


-- CONSULTA 4


SELECT
nombre_departamento,
SUM(total_horas) as total_horas_exitosas
FROM
mision,
grupo_de_trabajo,
departamento
WHERE
mision.GRUPO_DE_TRABAJO_id = grupo_de_trabajo.id
AND
grupo_de_trabajo.DEPARTAMENTO_id = departamento.id
AND
mision_exitosa = 'Si'
GROUP BY
nombre_departamento
HAVING
SUM(total_horas) > 100;


-- CONSULTA 5


SELECT
primer_nombre,
primer_apellido,
COUNT(reporte_amenaza.id) as cantidad_reportes
FROM
reporte_amenaza,
miembro,
persona
WHERE
reporte_amenaza.MIEMBRO_id = miembro.id
AND
miembro.PERSONA_idPERSONA = persona.idPERSONA
AND
tipo_miembro <> 'Civil'
GROUP BY
miembro.id,
primer_nombre,
primer_apellido
HAVING
COUNT(reporte_amenaza.id) > 1;






