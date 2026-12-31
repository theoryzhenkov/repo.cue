default:
    @just --list

# Create .env and approve .envrc, after cloning
setup:
    [ -f .env ] || cp .env.example .env
    direnv allow .

install:
    bun install --frozen-lockfile

dev: install
    bun run dev

build: install
    bun run build

docker-build:
    docker build $(docker-args) -t cue .

# Everything CI runs
check: build
    nixfmt --check flake.nix
    bun run typecheck
