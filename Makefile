.PHONY: lint test clean

# Builds use Forge when it is on PATH (the buildlib forge tool installs it),
# and plain cargo otherwise.
CARGO ?= $(if $(shell command -v forge 2>/dev/null),forge,cargo)

CRATES := -p ast-grep -p ast-grep-core -p ast-grep-config -p ast-grep-language -p ast-grep-lsp

lint:
	$(CARGO) check --locked $(CRATES) --all-targets

test:
	$(CARGO) test --locked $(CRATES)

clean:
	@if test -L ./target || { test -e ./target && ! test -d ./target; }; then \
	  printf '%s\n' 'make clean: ./target must be a local build directory' >&2; exit 1; \
	fi
	rm -rf -- ./target
