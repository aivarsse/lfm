.PHONY: check lint types test test-fast
check: lint types test

lint:
	uv run ruff check .
	uv run ruff format --check .

types:
	uv run ty check src tests

test:
	uv run pytest --cov=lfm --cov-branch --cov-report=xml --cov-report=term-missing

# Same suite across workers, for a faster local loop. Not the default: the serial
# run is the reproducible one.
test-fast:
	uv run pytest -n auto --cov=lfm --cov-branch --cov-report=xml --cov-report=term-missing
