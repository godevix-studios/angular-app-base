# Docker Setup para Angular App

Esta aplicación está configurada para ejecutarse en Docker con dos entornos: desarrollo y producción.

## 🚀 Inicio Rápido

### Opción 1: Usando el script interactivo
```bash
./docker-scripts.sh
```
Si esto no funciona puede que necesites ejecutar este comando
```bash
chmod +x <ruta del proyecto>/posible-saas__web/docker-scripts.sh
```

### Opción 2: Usando comandos npm
```bash
# Desarrollo
npm run docker:dev

# Producción
npm run docker:prod
```

### Opción 3: Usando Docker Compose directamente
```bash
# Desarrollo
docker-compose --profile dev up --build

# Producción
docker-compose --profile prod up --build
```

## 🔧 Entorno de Desarrollo

### Características:
- Hot reload activado
- Volumen montado para desarrollo en tiempo real
- Angular CLI disponible dentro del contenedor
- Puerto: 4200

### Acceder al contenedor para usar Angular CLI:
```bash
docker exec -it angular-app-dev sh

# Dentro del contenedor puedes ejecutar:
ng generate component mi-componente
ng generate service mi-servicio
ng build
```

### Comandos útiles dentro del contenedor:
```bash
# Generar componente
ng g c components/mi-componente

# Generar servicio
ng g s services/mi-servicio

# Generar módulo
ng g m modules/mi-modulo

# Ver ayuda de Angular CLI
ng help
```

## 🏭 Entorno de Producción

### Características:
- Imagen optimizada multi-stage
- Nginx como servidor web
- Gzip compression habilitado
- Headers de seguridad configurados
- Puerto: 80

## 📁 Estructura de Archivos Docker

```
proyecto/
├── Dockerfile.dev          # Imagen para desarrollo
├── Dockerfile.prod         # Imagen para producción
├── docker-compose.yml      # Orquestación de contenedores
├── nginx.conf             # Configuración de Nginx para producción
├── .dockerignore          # Archivos excluidos del contexto Docker
└── docker-scripts.sh      # Scripts de utilidad
```

## 🛠️ Comandos Disponibles

| Comando | Descripción |
|---------|-------------|
| `npm run docker:dev` | Inicia en modo desarrollo |
| `npm run docker:prod` | Inicia en modo producción |
| `npm run docker:build:dev` | Construye imagen de desarrollo |
| `npm run docker:build:prod` | Construye imagen de producción |
| `npm run docker:stop` | Detiene todos los contenedores |
| `npm run docker:clean` | Limpia contenedores e imágenes |

## 🔍 Solución de Problemas

### El contenedor no se inicia:
```bash
# Ver logs
docker-compose --profile dev logs -f

# Reconstruir desde cero
docker-compose --profile dev up --build --force-recreate
```

### Problemas con node_modules:
```bash
# Limpiar y reconstruir
npm run docker:clean
npm run docker:dev
```

### Acceder al contenedor para depuración:
```bash
docker exec -it angular-app-dev sh
```

## 📋 Requisitos

- Docker
- Docker Compose
- Git (opcional)

## 🌐 URLs

- **Desarrollo**: http://localhost:4200
- **Producción**: http://localhost:80
