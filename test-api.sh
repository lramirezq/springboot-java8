#!/bin/bash

echo "=== Probando API CRUD de Personas ==="
echo

echo "1. Crear primera persona (Juan Pérez)"
curl -X POST http://localhost:8080/api/personas \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Juan Pérez",
    "direccion": "Calle 123",
    "telefono": "555-1234",
    "email": "juan@email.com",
    "nacionalidad": "Mexicana"
  }'
echo -e "\n"

echo "2. Crear segunda persona (María García)"
curl -X POST http://localhost:8080/api/personas \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "María García",
    "direccion": "Avenida 456",
    "telefono": "555-5678",
    "email": "maria@email.com",
    "nacionalidad": "Española"
  }'
echo -e "\n"

echo "3. Obtener todas las personas"
curl -X GET http://localhost:8080/api/personas
echo -e "\n"

echo "4. Obtener persona por ID (ID: 1)"
curl -X GET http://localhost:8080/api/personas/1
echo -e "\n"

echo "5. Actualizar persona (ID: 1)"
curl -X PUT http://localhost:8080/api/personas/1 \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Juan Carlos Pérez",
    "direccion": "Nueva Avenida 789",
    "telefono": "555-9999",
    "email": "juancarlos@email.com",
    "nacionalidad": "Mexicana"
  }'
echo -e "\n"

echo "6. Verificar actualización - Obtener persona ID: 1"
curl -X GET http://localhost:8080/api/personas/1
echo -e "\n"

echo "7. Eliminar persona (ID: 2)"
curl -X DELETE http://localhost:8080/api/personas/2
echo -e "\n"

echo "8. Verificar eliminación - Obtener todas las personas"
curl -X GET http://localhost:8080/api/personas
echo -e "\n"

echo "9. Intentar obtener persona eliminada (ID: 2) - Debe devolver 404"
curl -X GET http://localhost:8080/api/personas/2
echo -e "\n"

echo "=== Pruebas completadas ==="