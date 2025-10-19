-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 21-02-2025 a las 17:22:43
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
-- Base de datos: `crud`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informatica`
--

CREATE TABLE `informatica` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fecha` timestamp NULL DEFAULT NULL,
  `estudiante` bigint(20) UNSIGNED NOT NULL,
  `nota` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `informatica`
--

INSERT INTO `informatica` (`id`, `fecha`, `estudiante`, `nota`) VALUES
(3, '2025-02-21 12:13:00', 5, 20),
(4, '2025-02-21 12:51:43', 6, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `cedula` varchar(100) NOT NULL,
  `correo_electronico` varchar(200) NOT NULL,
  `usuario` varchar(100) NOT NULL,
  `rol` enum('profesor','estudiante') NOT NULL,
  `password` varchar(255) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `apellido`, `cedula`, `correo_electronico`, `usuario`, `rol`, `password`, `fecha`) VALUES
(1, 'Lisandro', 'Castaneda', '28443176', 'lisandroc7145@gmail.com', 'lisa7145', 'profesor', '$2y$10$WRcmWAWIudesD.0LgNqCduW3iz5lIyAEyb9xn5fNLPUBW93e2A8T6', '2025-02-18 06:28:34'),
(5, 'luis', 'arturo', '1234', 'luisjimenezpalacios83@gmail.com', 'gerente', 'estudiante', '$2y$10$OMVWOIS6r8vXzcnGKkYlIOe4VxiEjGXGYKHSKjdvBrBoIP7IHO9x.', '2025-02-21 07:32:16'),
(6, 'ww', 'ww', '123456', 'test@gm.com', '2', 'estudiante', '$2y$10$wM/OufT.FnQ8Kbe7.kqIwuV2.JKEpgaLzuhUcBv0rxOFK.hy7qT2y', '2025-02-21 07:34:30'),
(7, 'art', 'asr', '654345', 'luisjimenezpwwalacios83@gmail.com', 'art', 'profesor', '$2y$10$uSppk19vdA7G4QqA.lKfzu4radrCmqrHJNmGLcQTzpJC0RLgb0vfG', '2025-02-21 07:36:23'),
(8, 'asa', 'asda', '111111', 'luisjimenezpalaciowws83@gmail.com', 'qq', 'profesor', '$2y$10$fYKXANfcCyfZ7AhYYqP82OpmyzIYhIfS/SEb2LuFhaWXGZpVKLDae', '2025-02-21 08:49:41');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `informatica`
--
ALTER TABLE `informatica`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `informatica`
--
ALTER TABLE `informatica`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
