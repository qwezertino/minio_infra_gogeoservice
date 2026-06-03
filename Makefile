.PHONY: network up down ps logs

## network: create the shared Docker network (run once, ever)
network:
	docker network create shared-infra 2>/dev/null || true

## up: create network if needed, then start MinIO
up: network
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
