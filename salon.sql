-- drop DB if exists and recreate (safe for repeated runs):
DROP DATABASE IF EXISTS salon;
CREATE DATABASE salon;

-- connect to salon (if running interactively in psql)
\c salon

-- create customers table
CREATE TABLE IF NOT EXISTS customers(
  customer_id SERIAL PRIMARY KEY,
  phone VARCHAR UNIQUE,
  name VARCHAR
);

-- create services table (name unique so we can safely INSERT ON CONFLICT DO NOTHING)
CREATE TABLE IF NOT EXISTS services(
  service_id SERIAL PRIMARY KEY,
  name VARCHAR UNIQUE
);

-- create appointments table
CREATE TABLE IF NOT EXISTS appointments(
  appointment_id SERIAL PRIMARY KEY,
  customer_id INTEGER REFERENCES customers(customer_id),
  service_id INTEGER REFERENCES services(service_id),
  time VARCHAR
);

-- insert at least 3 services (if they already exist, skip)
INSERT INTO services(name)
VALUES('cut'),('color'),('perm')
ON CONFLICT (name) DO NOTHING;
