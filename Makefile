PROJECT_NAME=web-nginx-docker
SERVICE=web

.PHONY: help build up down restart logs ps test clean prune

help:
	@echo "Comandos disponibles:"
	@echo "  make build    -> Construye la imagen"
	@echo "  make up       -> Levanta el servicio"
	@echo "  make down     -> Para los contenedores"
	@echo "  make restart  -> Reinicia el servicio"
	@echo "  make logs     -> Muestra logs"
	@echo "  make ps       -> Estado de contenedores"
	@echo "  make test     -> Prueba acceso web"
	@echo "  make clean    -> Elimina imagenes del proyecto"

build:
	docker compose build

up:
	docker compose up -d

down:
	docker compose down

restart:
	docker compose down
	docker compose up -d

logs:
	docker compose logs -f

ps:
	docker compose ps

test:
	@curl -I http://localhost:8080 | head -n 1

clean:
	docker compose down --rmi local
