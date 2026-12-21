
# AgendaTurnos

## 1. Descripción del proyecto

AgendaTurnos es un portal web de atención médica desarrollado como proyecto académico para la asignatura DevOps de IACC.

Su propósito es presentar información sobre atención médica, especialidades, horarios disponibles y permitir al usuario acceder a una sección de solicitud de hora.

El proyecto utiliza Docker para empaquetar y ejecutar la aplicación web, Nginx como servidor y GitHub Actions para automatizar los procesos de integración y despliegue continuo.

## 2. Objetivos del proyecto

- Desarrollar un portal web utilizando HTML y CSS.
- Implementar un entorno de ejecución mediante Docker.
- Configurar servicios utilizando Docker Compose.
- Monitorear el estado y consumo de recursos del contenedor.
- Revisar registros de actividad mediante Docker Logs.
- Automatizar la construcción, pruebas y despliegue mediante GitHub Actions.

## 3. Tecnologías utilizadas

- HTML5: estructura del portal web.
- CSS3: diseño y presentación visual.
- Docker: construcción y ejecución de contenedores.
- Docker Compose: configuración y administración del servicio.
- Nginx: servidor web.
- Git y GitHub: control de versiones y almacenamiento del proyecto.
- GitHub Actions: automatización CI/CD.

## 4. Estructura del proyecto

```text
agendaturnos/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── evidencias/
│
├── src/
│   ├── index.html
│   ├── styles.css
│   └── verificacion.html
│
├── .gitignore
├── Dockerfile
├── compose.yaml
└── README.md
```

## 5. Ejecución del proyecto

Para ejecutar AgendaTurnos se requiere tener instalado Docker Desktop y Docker Compose.

Desde la terminal, dentro de la carpeta del proyecto, ejecutar:

```bash
docker compose -f compose.yaml up -d --build
```

Este comando construye la imagen y levanta el contenedor en segundo plano.

## 6. Acceso a la aplicación

Una vez iniciado el servicio, se puede acceder desde el navegador:

- Portal principal: http://localhost:8080
- Página de verificación: http://localhost:8080/verificacion.html

## 7. Monitoreo del servicio

Para comprobar el estado del contenedor:

```bash
docker compose ps
```

Para revisar el consumo de recursos:

```bash
docker stats --no-stream agendaturnos-web
```

Para consultar los registros del servidor:

```bash
docker logs --tail 50 agendaturnos-web
```

Estas herramientas permiten observar el estado del servicio, el consumo de CPU y memoria, y las solicitudes recibidas por Nginx.

## 8. Pruebas realizadas

Durante la ejecución del proyecto se realizaron las siguientes comprobaciones:

- Validación de la configuración de Docker Compose.
- Comprobación del estado saludable del contenedor.
- Monitoreo de CPU y memoria mediante Docker Stats.
- Revisión de registros mediante Docker Logs.
- Generación de 20 solicitudes HTTP al portal.
- Verificación de la página principal y de la ruta de comprobación.

Las 20 solicitudes generadas al portal recibieron respuestas HTTP 200.

También se comprobó que la página principal y la ruta de verificación respondieran correctamente con HTTP 200, mientras que una dirección inexistente devolviera HTTP 404.

## 9. Integración y despliegue continuo (CI/CD)

El proyecto utiliza GitHub Actions mediante el archivo:

`.github/workflows/ci-cd.yml`

El pipeline está compuesto por tres trabajos:

1. Build: construcción de la imagen Docker de AgendaTurnos.
2. Test: comprobación de archivos, contenido del portal y configuración de Docker Compose.
3. Deploy: despliegue simulado del servicio y comprobación de la respuesta HTTP.

El trabajo Deploy depende de la aprobación de Test y se ejecuta únicamente cuando los cambios se incorporan mediante push a la rama main.

## 10. Control de versiones

El proyecto utiliza Git y GitHub para mantener el historial de cambios.

Se consideran las siguientes ramas:

- main: rama principal del proyecto.
- feature/mejoras-agendaturnos: rama de desarrollo de mejoras.

## 11. Autor

Proyecto académico desarrollado por:

Jonatan Antonio Romero Flores

Asignatura: DevOps

Institución: IACC
