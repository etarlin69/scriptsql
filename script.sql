-- script.sql

DROP DATABASE IF EXISTS reportes_incidentes;
CREATE DATABASE reportes_incidentes
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE reportes_incidentes;

CREATE TABLE provincias (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE municipios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  provincia_id INT NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  UNIQUE(provincia_id, nombre),
  FOREIGN KEY (provincia_id)
    REFERENCES provincias(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE barrios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  municipio_id INT NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  UNIQUE(municipio_id, nombre),
  FOREIGN KEY (municipio_id)
    REFERENCES municipios(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE tipos_incidentes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  rol ENUM('reportero','validador','admin')
    NOT NULL DEFAULT 'reportero',
  creado_en DATETIME NOT NULL
    DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE incidencias (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fecha_ocurrencia DATETIME NOT NULL,
  titulo VARCHAR(150) NOT NULL,
  descripcion TEXT,
  provincia_id INT NOT NULL,
  municipio_id INT NOT NULL,
  barrio_id INT NOT NULL,
  latitud DECIMAL(10,8),
  longitud DECIMAL(11,8),
  muertos INT DEFAULT 0,
  heridos INT DEFAULT 0,
  perdida DECIMAL(12,2),
  link_red_social VARCHAR(255),
  foto VARCHAR(255),
  estado ENUM('pendiente','aprobado','rechazado')
    NOT NULL DEFAULT 'pendiente',
  reportero_id INT NOT NULL,
  creado_en DATETIME NOT NULL
    DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (provincia_id)
    REFERENCES provincias(id),
  FOREIGN KEY (municipio_id)
    REFERENCES municipios(id),
  FOREIGN KEY (barrio_id)
    REFERENCES barrios(id),
  FOREIGN KEY (reportero_id)
    REFERENCES usuarios(id)
) ENGINE=InnoDB;

CREATE TABLE incidencia_tipos (
  incidencia_id INT NOT NULL,
  tipo_id       INT NOT NULL,
  PRIMARY KEY(incidencia_id, tipo_id),
  FOREIGN KEY (incidencia_id)
    REFERENCES incidencias(id)
    ON DELETE CASCADE,
  FOREIGN KEY (tipo_id)
    REFERENCES tipos_incidentes(id)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE comentarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  incidencia_id INT NOT NULL,
  usuario_id    INT NOT NULL,
  comentario    TEXT NOT NULL,
  creado_en     DATETIME NOT NULL
    DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (incidencia_id)
    REFERENCES incidencias(id)
    ON DELETE CASCADE,
  FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id)
) ENGINE=InnoDB;

CREATE TABLE correcciones (
  id INT AUTO_INCREMENT PRIMARY KEY,
  incidencia_id INT NOT NULL,
  usuario_id    INT NOT NULL,
  campo         VARCHAR(50) NOT NULL,
  valor_sugerido TEXT NOT NULL,
  estado        ENUM('pendiente','aprobado','rechazado')
    NOT NULL DEFAULT 'pendiente',
  creado_en     DATETIME NOT NULL
    DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (incidencia_id)
    REFERENCES incidencias(id)
    ON DELETE CASCADE,
  FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id)
) ENGINE=InnoDB;
