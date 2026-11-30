[README.md](https://github.com/user-attachments/files/35647946/README.md)
# 🛒 RetailPro — Base de Datos Relacional (`Ventas_Tech_DB`)

**Módulo 3 · Pre-entrega: Script SQL para esquema normalizado y datos iniciales**

Este repositorio contiene el script DDL y DML en **SQL Server (T-SQL)** para la creación, poblamiento y validación de la base de datos relacional normalizada hasta Tercera Forma Normal (**3NF**), correspondiente al proyecto integrador de Data Analytics.

---

## Estructura del Repositorio

```text
├── ventas_tech_db.sql   # Script principal: DROP, CREATE TABLE, INSERT INTO y consultas de validación
└── README.md            # Documentación técnica del modelo y guía de ejecución
```

---

## Arquitectura del Modelo Relacional

El esquema implementa un modelo normalizado compuesto por **3 tablas de dimensiones** y **1 tabla central de hechos**, garantizando la integridad referencial mediante claves primarias (`PK`) y claves foráneas (`FK`):

| Tabla | Rol | Clave Primaria | Claves Foráneas | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| **`Categorias`** | Dimensión | `id_categoria` | — | Catálogo maestro de familias de productos tecnológicos. |
| **`Clientes`** | Dimensión | `id_cliente` | — | Registro maestro de compradores con restricción `UNIQUE` en `email`. |
| **`Productos`** | Dimensión | `id_producto` | `id_categoria` → `Categorias` | Inventario de productos con precios (`DECIMAL(10,2)`), stock y estado activo. |
| **`Ventas`** | Hechos | `id_venta` | `id_cliente` → `Clientes`<br>`id_producto` → `Productos` | Tabla transaccional central con cantidades, precios unitarios y fechas. |

### Diagrama Lógico de Relaciones (`1:N`)
```text
Categorias (1) ──────< (N) Productos (1) ──────< (N) Ventas (N) >────── (1) Clientes
```

---

## Instrucciones de Ejecución (SQL Server)

1. Abre **SQL Server Management Studio (SSMS)** y conéctate a tu instancia local del servidor.
2. Abre el archivo `ventas_tech_db.sql`.
3. Ejecuta el bloque inicial (`CREATE DATABASE Ventas_Tech_DB;`) si es la primera vez que creas la base de datos.
4. Ejecuta el resto del script (`F5`). El archivo incluye sentencias `DROP TABLE IF EXISTS` en orden inverso de dependencias, por lo que es **100% idempotente y repetible**.

---

## Validación de Datos Cargados

Al finalizar la ejecución, las consultas `SELECT` de validación al final del script devuelven exactamente los **25 registros iniciales** distribuidos de la siguiente manera:

* **`Categorias`:** 4 registros
* **`Clientes`:** 5 registros
* **`Productos`:** 6 registros
* **`Ventas`:** 10 registros

---

## Tecnologías Utilizadas
* **Motor de Base de Datos:** Microsoft SQL Server
* **Entorno de Desarrollo:** SQL Server Management Studio (SSMS)
* **Control de Versiones:** Git & GitHub
