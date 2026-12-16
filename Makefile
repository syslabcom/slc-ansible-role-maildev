.PHONY: test
test: dependencies
	PATH="$(CURDIR)/.venv/bin:$$PATH" molecule test

.venv/bin/python:
	uv venv .venv

.PHONY: dependencies
dependencies: .venv/bin/python
	uv pip install --python .venv/bin/python -r requirements.txt -c constraints.txt
