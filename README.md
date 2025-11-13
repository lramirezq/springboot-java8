# Spring Boot API CRUD - Java 1.8

![Java](https://img.shields.io/badge/Java-1.8-orange)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-2.1.18-green)
![SQLite](https://img.shields.io/badge/SQLite-3.34.0-blue)
![Maven](https://img.shields.io/badge/Maven-3.6+-red)

API REST simple para gestión de personas desarrollada con **Spring Boot 2.1.18** y **Java 1.8**, utilizando **SQLite** como base de datos.

## 🚀 Características

- **Java 1.8** - Compatible con versiones legacy
- **Spring Boot 2.1.18** - Framework web robusto
- **SQLite** - Base de datos ligera sin configuración
- **JPA/Hibernate** - ORM para manejo de datos
- **API REST** - Operaciones CRUD completas
- **Maven** - Gestión de dependencias

## 📋 Requisitos

- Java 1.8 o superior
- Maven 3.6+
- Git

## 🛠️ Instalación y Ejecución

### 1. Clonar el repositorio
```bash
git clone git@github.com:lramirezq/springboot-java8.git
cd springboot-java8
```

### 2. Ejecutar la aplicación
```bash
mvn spring-boot:run
```

La aplicación se ejecutará en: `http://localhost:8080`

## 📊 Modelo de Datos

La entidad **Persona** contiene los siguientes campos:

| Campo | Tipo | Descripción |
|-------|------|-------------|
| id | Long | Identificador único (auto-generado) |
| nombre | String | Nombre completo |
| direccion | String | Dirección de residencia |
| telefono | String | Número telefónico |
| email | String | Correo electrónico |
| nacionalidad | String | Nacionalidad |

## 🔗 Endpoints API

### Obtener todas las personas
```bash
curl -X GET http://localhost:8080/api/personas
```

**Respuesta:**
```json
[
  {
    "id": 1,
    "nombre": "Juan Pérez",
    "direccion": "Calle 123",
    "telefono": "555-1234",
    "email": "juan@email.com",
    "nacionalidad": "Mexicana"
  }
]
```

### Obtener persona por ID
```bash
curl -X GET http://localhost:8080/api/personas/1
```

### Crear nueva persona
```bash
curl -X POST http://localhost:8080/api/personas \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Juan Pérez",
    "direccion": "Calle 123",
    "telefono": "555-1234",
    "email": "juan@email.com",
    "nacionalidad": "Mexicana"
  }'
```

### Actualizar persona
```bash
curl -X PUT http://localhost:8080/api/personas/1 \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Juan Carlos Pérez",
    "direccion": "Avenida 456",
    "telefono": "555-5678",
    "email": "juancarlos@email.com",
    "nacionalidad": "Mexicana"
  }'
```

### Eliminar persona
```bash
curl -X DELETE http://localhost:8080/api/personas/1
```

## 🧪 Pruebas Automatizadas

Ejecuta el script de pruebas incluido:

```bash
./test-api.sh
```

Este script realiza:
1. Creación de personas
2. Consulta de todas las personas
3. Consulta por ID
4. Actualización de datos
5. Eliminación de registros
6. Validación de errores 404

## 🗄️ Base de Datos

- **Tipo:** SQLite
- **Archivo:** `personas.db` (se crea automáticamente)
- **Ubicación:** Directorio raíz del proyecto
- **Configuración:** Sin configuración adicional requerida

## 🏗️ Estructura del Proyecto

```
src/
├── main/
│   ├── java/com/example/apisimple/
│   │   ├── ApiSimpleApplication.java    # Clase principal
│   │   ├── Persona.java                 # Entidad JPA
│   │   ├── PersonaRepository.java       # Repositorio JPA
│   │   └── PersonaController.java       # Controlador REST
│   └── resources/
│       └── application.properties       # Configuración
├── test-api.sh                          # Script de pruebas
└── pom.xml                              # Configuración Maven
```

## ⚙️ Configuración

### application.properties
```properties
spring.datasource.url=jdbc:sqlite:personas.db
spring.datasource.driver-class-name=org.sqlite.JDBC
spring.jpa.hibernate.ddl-auto=create-drop
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.sqlite.hibernate.dialect.SQLiteDialect
server.port=8080
```

## 🤝 Contribuir

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📝 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para detalles.

## 👨💻 Autor

**Luis Ramírez** - [lramirezq](https://github.com/lramirezq)

---

⭐ ¡Dale una estrella si este proyecto te fue útil!