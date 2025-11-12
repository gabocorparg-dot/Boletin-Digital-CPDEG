-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-11-2025 a las 08:26:26
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `boletin_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materias`
--

CREATE TABLE `materias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `materias`
--

INSERT INTO `materias` (`id`, `nombre`) VALUES
(4, 'Asistencia 2'),
(5, 'Hardware 4'),
(2, 'Inglés Técnico'),
(3, 'Marco Jurídico y Derechos del Trabajador'),
(1, 'Matemáticas'),
(6, 'Prácticas Profesionalizantes 2'),
(7, 'Programación 4'),
(8, 'Redes 3');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notas`
--

CREATE TABLE `notas` (
  `id` int(11) NOT NULL,
  `alumnoId` int(11) NOT NULL,
  `materiaId` int(11) NOT NULL,
  `informe1` varchar(10) DEFAULT '',
  `informe2` varchar(10) DEFAULT '',
  `cuatri1` varchar(10) DEFAULT '',
  `informe1_c2` varchar(10) DEFAULT '',
  `informe2_c2` varchar(10) DEFAULT '',
  `cuatri2` varchar(10) DEFAULT '',
  `rec_dic` varchar(10) DEFAULT '',
  `rec_feb` varchar(10) DEFAULT '',
  `nota_final` varchar(10) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notas`
--

INSERT INTO `notas` (`id`, `alumnoId`, `materiaId`, `informe1`, `informe2`, `cuatri1`, `informe1_c2`, `informe2_c2`, `cuatri2`, `rec_dic`, `rec_feb`, `nota_final`) VALUES
(1, 5, 4, '7', '7', '7', '8', '9', '8', '-', '-', '8'),
(2, 5, 5, '8', '8', '7', '7', '7', '8', '-', '-', '8'),
(3, 5, 2, '6', '7', '7', '7', '7', '7', '-', '-', '7'),
(4, 5, 3, '8', '8', '8', '7', '7', '8', '-', '-', '8'),
(5, 5, 1, '6', '6', '6', '6', '7', '7', '-', '-', '7'),
(6, 5, 6, '6', '6', '6', '6', '6', '6', '-', '-', '6'),
(7, 5, 7, '8', '8', '8', '8', '9', '8', '-', '-', '8'),
(8, 5, 8, '6', '7', '7', '7', '7', '8', '-', '-', '8'),
(17, 6, 4, '7', '9', '8', '8', '8', '9', '-', '-', '7'),
(18, 6, 5, '8', '8', '8', '8', '8', '9', '-', '-', '9'),
(19, 6, 2, '7', '7', '7', '8', '9', '9', '-', '-', '9'),
(20, 6, 3, '8', '8', '8', '8', '9', '9', '-', '-', '9'),
(21, 6, 1, '7', '7', '7', '8', '8', '8', '-', '-', '8'),
(22, 6, 6, '7', '7', '8', '8', '9', '9', '-', '-', '9'),
(23, 6, 7, '6', '7', '7', '8', '8', '8', '-', '-', '8'),
(24, 6, 8, '7', '7', '8', '8', '9', '9', '-', '-', '9');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `clave` varchar(255) NOT NULL,
  `rol` enum('ALUMNO','PROFESOR','ADMIN') NOT NULL,
  `curso` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `email`, `nombre`, `clave`, `rol`, `curso`) VALUES
(1, 'admin@colegio.edu', 'Administrador', '$2b$10$6WY4JL/CNQK.9hgRwMurrurOLIl1V6dlIWBXVDms4haAMbHHM6Bj6', 'ADMIN', NULL),
(2, 'profe@colegio.edu', 'Matías Fernandez', '$2b$10$Iarrq4mZvdD/tHgLlfDxQOr06JD/djNCeMgeqHeGtgLh4MY1QcXue', 'PROFESOR', NULL),
(5, 'fbenjaminsh@gmail.com', 'Benjamin Subelza 7mo 3ra', '$2b$10$8hu/VeCIfj7HJtX/9MLi5OtxQrH68XDWU6O6wxYnWyB6O/Iw4nIXe', 'ALUMNO', NULL),
(6, 'magui@gmail.com', 'Florencia Salinas 7mo 2da', '$2b$10$9Jy7EZA24gqTQGWwgsVR3.P8n3EG8.wJHtrrTswS0aDkEh.eXXXBC', 'ALUMNO', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `materias`
--
ALTER TABLE `materias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `notas`
--
ALTER TABLE `notas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `alumno_materia` (`alumnoId`,`materiaId`),
  ADD KEY `materiaId` (`materiaId`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `materias`
--
ALTER TABLE `materias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `notas`
--
ALTER TABLE `notas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `notas`
--
ALTER TABLE `notas`
  ADD CONSTRAINT `notas_ibfk_1` FOREIGN KEY (`alumnoId`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notas_ibfk_2` FOREIGN KEY (`materiaId`) REFERENCES `materias` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
