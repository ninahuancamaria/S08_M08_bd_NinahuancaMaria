-- ============================================
-- BASE DE DATOS: petcare_db
-- TEMA: Servicio para mascotas - Adopciones
-- ============================================

-- 1. Crear la base de datos
CREATE DATABASE petcare_db;
GO

USE petcare_db;
GO

-- 2. Crear tabla principal
CREATE TABLE mascotas (
  id          INT PRIMARY KEY IDENTITY(1,1),
  nombre      VARCHAR(100)  NOT NULL,
  especie     VARCHAR(50)   NOT NULL,
  raza        VARCHAR(100)  NOT NULL,
  edad        INT           NOT NULL,
  descripcion VARCHAR(255)  NOT NULL,
  estado      VARCHAR(50)   NOT NULL DEFAULT 'Disponible'
);
GO

-- 3. Insertar datos de prueba
INSERT INTO mascotas (nombre, especie, raza, edad, descripcion, estado) VALUES
('Firulais',  'Perro', 'Labrador',       3, 'Muy jugueton y cariñoso, le encanta correr.',    'Disponible'),
('Michi',     'Gato',  'Siamés',         2, 'Tranquilo y limpio, ideal para departamento.',   'Disponible'),
('Rocky',     'Perro', 'Bulldog',        5, 'Adulto tranquilo, perfecto para familias.',       'En proceso'),
('Luna',      'Gato',  'Angora',         1, 'Pequeña y juguetona, busca un hogar cálido.',    'Disponible'),
('Toby',      'Perro', 'Golden Retriever',4,'Amigable con niños y otros animales.',            'Adoptado'),
('Nala',      'Perro', 'Husky',          2, 'Activa y llena de energía, necesita espacio.',   'Disponible'),
('Pelusa',    'Gato',  'Persa',          3, 'Cariñosa y tranquila, ama los mimos.',           'En proceso'),
('Max',       'Perro', 'Pastor Alemán',  6, 'Obediente y protector, ya está entrenado.',      'Disponible');
GO

-- 4. Verificar datos insertados
SELECT * FROM mascotas;
GO