#!/bin/bash

# Scripts de utilidad para Docker

echo "=== Scripts de Docker para Angular App ==="
echo ""
echo "Selecciona una opción:"
echo "1. Ejecutar en modo desarrollo"
echo "2. Ejecutar en modo producción"
echo "3. Construir imagen de desarrollo"
echo "4. Construir imagen de producción"
echo "5. Detener todos los contenedores"
echo "6. Limpiar contenedores e imágenes"
echo "7. Acceder al contenedor de desarrollo (bash)"
echo ""

read -p "Ingresa tu opción (1-7): " option

case $option in
    1)
        echo "🚀 Iniciando aplicación en modo desarrollo..."
        docker-compose --profile dev up --build -d
        ;;
    2)
        echo "🚀 Iniciando aplicación en modo producción..."
        docker-compose --profile prod up --build
        ;;
    3)
        echo "🔨 Construyendo imagen de desarrollo..."
        docker build -f Dockerfile.dev -t angular-app:dev .
        ;;
    4)
        echo "🔨 Construyendo imagen de producción..."
        docker build -f Dockerfile.prod -t angular-app:prod .
        ;;
    5)
        echo "🛑 Deteniendo todos los contenedores..."
        docker-compose --profile dev --profile prod down
        ;;
    6)
        echo "🧹 Limpiando contenedores e imágenes..."
        docker-compose --profile dev --profile prod down --rmi all --volumes --remove-orphans
        docker system prune -f
        ;;
    7)
        echo "🔧 Accediendo al contenedor de desarrollo..."
        docker exec -it angular-app-dev sh
        ;;
    *)
        echo "❌ Opción inválida"
        ;;
esac
