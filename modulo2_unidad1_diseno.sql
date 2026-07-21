-- CREACIÓN TABLA Clientes

CREATE TABLE Clientes(
  id_clientes INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  perfil_bio TEXT,
  fecha_registro DATETIME NOT NULL
);
-- perfil_bio No es NOT NULL conciderado como opcional
-- No todos tendran una descripción.
-- TEXT ya que en caso de introducir es texto muy largo para VARCHAR.

-- CREACIÓN TABLA Productos

CREATE TABLE Productos(
  id_producto INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
  descripcion VARCHAR(255) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  esta_activo INT
);
-- esta_activo (INT): 1 = activo, 0 = inactivo.
-- Se usa un número en vez de texto porque ocupa menos espacio,
-- es más fácil de filtrar (WHERE esta_activo = 1) y evita errores
-- de tipeo que sí pueden pasar con texto (ej: 'Si', 'SI', 'si').
