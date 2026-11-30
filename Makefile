.PHONY: install test lint demo dashboard

install:
	pip install -e ".[dev]"

test:
	pytest -q

lint:
	ruff check src tests dashboard.py scripts

demo:
	PYTHONPATH=src python scripts/demo.py

dashboard:
	streamlit run dashboard.py
