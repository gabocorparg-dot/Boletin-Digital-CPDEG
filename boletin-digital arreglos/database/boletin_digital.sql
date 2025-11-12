-- --- Estructura para la tabla `usuarios` ---
-- Almacena a todos: alumnos, profesores y administradores
CREATE TABLE `usuarios` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `email` VARCHAR(100) NOT NULL UNIQUE,
  `nombre` VARCHAR(255) NOT NULL,
  `clave` VARCHAR(255) NOT NULL, -- Contraseña hasheada (cifrada)
  `rol` ENUM('ALUMNO', 'PROFESOR', 'ADMIN') NOT NULL,
  `curso` VARCHAR(50) DEFAULT NULL -- Opcional, solo para alumnos
) ENGINE=InnoDB;

-- --- Estructura para la tabla `materias` ---
-- Un catálogo de todas las materias disponibles
CREATE TABLE `materias` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- --- Estructura para la tabla `notas` ---
-- Conecta a un alumno con una materia y almacena sus notas
CREATE TABLE `notas` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `alumnoId` INT NOT NULL, -- El ID del alumno de la tabla 'usuarios'
  `materiaId` INT NOT NULL, -- El ID de la tabla 'materias'
  
  -- Columnas de notas "rudimentarias"
  `informe1` VARCHAR(10) DEFAULT '',
  `informe2` VARCHAR(10) DEFAULT '',
  `cuatri1` VARCHAR(10) DEFAULT '',
  `informe1_c2` VARCHAR(10) DEFAULT '',
  `informe2_c2` VARCHAR(10) DEFAULT '',
  `cuatri2` VARCHAR(10) DEFAULT '',
  `rec_dic` VARCHAR(10) DEFAULT '',
  `rec_feb` VARCHAR(10) DEFAULT '',
  `nota_final` VARCHAR(10) DEFAULT '',
  
  -- Conexiones (Foreign Keys) --
  FOREIGN KEY (`alumnoId`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`materiaId`) REFERENCES `materias` (`id`),
  
  -- Evita que un alumno tenga la misma materia dos veces
  UNIQUE KEY `alumno_materia` (`alumnoId`, `materiaId`)
) ENGINE=InnoDB;