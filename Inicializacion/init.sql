-- Archivo: init.sql
-- Crea las tablas y el esquema para la base de datos de PostgreSQL

-- Define el tipo ENUM para el género
CREATE TYPE gender_enum AS ENUM ('Masculino', 'Femenino', 'Otro', 'Prefiero no decirlo');

-- Define el tipo ENUM para el rol de la cuenta
CREATE TYPE rol_enum AS ENUM ('Administrador', 'Usuario');

-- Tabla para almacenar la información de los usuarios (pacientes)
CREATE TABLE IF NOT EXISTS user_information (
    patient_id UUID PRIMARY KEY not null,
    name VARCHAR(255),
    date_of_birth DATE,
    gender gender_enum,
    email VARCHAR(255),
    password VARCHAR(255),
    medical_history TEXT,
    rol_account rol_enum
);

-- Inserta usuarios de ejemplo
INSERT INTO user_information (patient_id, name, date_of_birth, gender, email, password, medical_history, rol_account) VALUES
('20250831-5f21-4f32-8e12-28e441467a18', 'Juan Pérez', '1990-05-15', 'Masculino', 'juan@gmail.com', 'juan123', 'Sin condiciones médicas conocidas', 'Usuario'),