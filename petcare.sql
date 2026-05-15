-- ============================================================
--  PetCare Database - SQL Server
--  Proyecto: S09_M09_fe_NinahuancaMaria
-- ============================================================

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'petcare_db')
BEGIN
    CREATE DATABASE petcare_db;
END
GO

USE petcare_db;
GO

-- ============================================================
--  TABLA: mascotas
-- ============================================================
IF OBJECT_ID('dbo.mascotas', 'U') IS NOT NULL
    DROP TABLE dbo.mascotas;
GO

CREATE TABLE dbo.mascotas (
    id          INT IDENTITY(1,1)   PRIMARY KEY,
    nombre      NVARCHAR(100)       NOT NULL,
    especie     NVARCHAR(50)        NOT NULL,
    raza        NVARCHAR(100)       NOT NULL,
    edad        INT                 NOT NULL CHECK (edad >= 0 AND edad <= 30),
    descripcion NVARCHAR(500)       NOT NULL,
    estado      NVARCHAR(50)        NOT NULL
                                    DEFAULT 'Disponible'
                                    CHECK (estado IN ('Disponible', 'En proceso', 'Adoptado')),
    created_at  DATETIME2           DEFAULT GETDATE(),
    updated_at  DATETIME2           DEFAULT GETDATE()
);
GO

-- ============================================================
--  TABLA: contactos
-- ============================================================
IF OBJECT_ID('dbo.contactos', 'U') IS NOT NULL
    DROP TABLE dbo.contactos;
GO

CREATE TABLE dbo.contactos (
    id          INT IDENTITY(1,1)   PRIMARY KEY,
    nombre      NVARCHAR(150)       NOT NULL,
    email       NVARCHAR(200)       NOT NULL,
    telefono    NVARCHAR(20)        NULL,
    mascota     NVARCHAR(100)       NULL,
    servicio    NVARCHAR(100)       NULL,
    mensaje     NVARCHAR(1000)      NOT NULL,
    created_at  DATETIME2           DEFAULT GETDATE()
);
GO

-- ============================================================
--  DATOS DE PRUEBA: mascotas
-- ============================================================
INSERT INTO dbo.mascotas (nombre, especie, raza, edad, descripcion, estado) VALUES
('Firulais',  'Perro',  'Labrador Retriever', 3,  'Muy juguetón y cariñoso, le encanta correr en el parque.',          'Disponible'),
('Michi',     'Gato',   'Siamés',             2,  'Tranquilo y curioso, ideal para departamentos.',                    'Disponible'),
('Pelusa',    'Conejo', 'Angora',             1,  'Suave y dócil, perfecto para niños.',                               'En proceso'),
('Rocky',     'Perro',  'Bulldog Francés',    4,  'Leal y protector, se lleva bien con otros animales.',               'Adoptado'),
('Nala',      'Gato',   'Persa',              5,  'Elegante y tranquila, disfruta de los mimos.',                      'Disponible'),
('Coco',      'Ave',    'Loro Amazónico',     6,  'Muy inteligente, puede aprender palabras y canciones.',             'Disponible'),
('Toby',      'Perro',  'Golden Retriever',   2,  'Energético y amigable, ideal para familias con niños.',             'En proceso'),
('Luna',      'Gato',   'Maine Coon',         3,  'Grande y afectuosa, le gusta explorar cada rincón de la casa.',     'Disponible');
GO

-- ============================================================
--  DATOS DE PRUEBA: contactos
-- ============================================================
INSERT INTO dbo.contactos (nombre, email, telefono, mascota, servicio, mensaje) VALUES
('María López',    'maria@email.com',   '+51 987 654 321', 'Firulais', 'Consulta Veterinaria', 'Quisiera agendar una consulta para mi perro.'),
('Carlos Pérez',   'carlos@email.com',  '+51 912 345 678', NULL,       'Adopción',             'Me interesa adoptar un gato adulto.'),
('Ana Torres',     'ana@email.com',     NULL,              'Michi',    'Peluquería & Spa',     'Necesito información sobre el servicio de grooming.');
GO

-- Verificación
SELECT 'mascotas' AS tabla, COUNT(*) AS registros FROM dbo.mascotas
UNION ALL
SELECT 'contactos', COUNT(*) FROM dbo.contactos;
GO



select * from contactos;
select * from mascotas