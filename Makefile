.PHONY: up down ps logs

## up: create network if needed, then start MinIO
up:
	mkdir -p data
	docker compose up -d

## down: stop MinIO (data preserved in ./data)
down:
	docker compose down

## ps: show container status
ps:
	docker compose ps

## logs: tail MinIO logs
logs:
	docker compose logs -f
