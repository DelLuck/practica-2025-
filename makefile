# Переменные которые будут использоваться в наших командах (Таргетах)
DB_USER := scanner_user
DB_PASSWORD := scanner_pass
DB_NAME := scanner_db
DB_HOST := db  # Имя сервиса в docker-compose.yml
DB_PORT := 5432
DB_DSN := "postgres://$(DB_USER):$(DB_PASSWORD)@$(DB_HOST):$(DB_PORT)/$(DB_NAME)?sslmode=disable"
MIGRATE := migrate -path ./migrations -database $(DB_DSN)

# Таргет для создания новой миграции
migrate-new:
	docker-compose exec db migrate create -ext sql -dir ./migrations ${NAME}

# Применение миграций
migrate:
	docker-compose exec db $(MIGRATE) up

# Откат миграций
migrate-down:
	docker-compose exec db $(MIGRATE) down
#test
# для удобства добавим команду run, которая будет запускать наше приложение
run:
	go run cmd/app/main.go

# Таргет для запуска контейнеров
up:
	docker-compose up -d

# Таргет для остановки контейнеров
down:
	docker-compose down

# Таргет для создания таблиц в базе данных
create_tables:
	docker-compose exec db psql -U $(DB_USER) -d $(DB_NAME) -c "CREATE TABLE example (id SERIAL PRIMARY KEY, name VARCHAR(100));"
	docker-compose exec db psql -U $(DB_USER) -d $(DB_NAME) -c "INSERT INTO example (name) VALUES ('Test');"
	docker-compose exec db psql -U $(DB_USER) -d $(DB_NAME) -c "SELECT * FROM example;"