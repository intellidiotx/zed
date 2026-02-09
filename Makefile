.PHONY: init

init: ## Install all dependencies for Zed setup
	git submodule update --init --recursive
	uv tool install ./markdown-preview
