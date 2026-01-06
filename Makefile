
SHELL         := bash
.DEFAULT_GOAL := build

BIN = main

.PHONY: fmt
fmt:
	go fmt ./...

.PHONY: vet
vet: fmt
	go vet ./...

.PHONY: build
build: vet ## Go: Build
	go build -o $(BIN)

.PHONY: run
run: ## Go: run
	./$(BIN)

.PHONY: clean
clean: ## Go: clean
	go clean

.PHONY: help
help:
	@echo "Usage: make <target> <variables>"
	@echo "------------------- Targets --------------------------"
	@grep -h -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "- make \033[36m%-10s\033[0m %s\n", $$1, $$2}'

