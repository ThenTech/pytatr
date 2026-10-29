# See https://github.com/casey/just

export HOME := home_directory()


#######################################
# Development
#######################################

sync:
    uv sync --dev
upgrade:
	uv lock --upgrade
	uv sync --upgrade --group dev

# Test src/pytatr.py against tasks/README.md and README.md
test *args:
    uv run --quiet src/test_pytatr.py {{args}}


#######################################
# Tasks (see tasks/README.md)
#######################################

# List open tasks, e.g. `just tasks --tag bug --lt 50`
[positional-arguments]
tasks *args:
    @uv run --quiet src/pytatr.py ls "$@"

# Task commands: ls, new, find, ref, summary, todo, help (e.g. `just task find 202610`)
[positional-arguments]
task command="help" *args:
    @uv run --quiet src/pytatr.py "$@"


#######################################
# Tooling
#######################################

lint:
    uv run ruff check src
format:
	uv run ruff check --select I --fix src
	uv run ruff format src
