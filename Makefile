.PHONY: clean all

all:
	set -euo pipefail; \
	find . -maxdepth 1 -type f -not -path "./README.md" -not -path "./Makefile" \
		-exec sh -c 'chmod +x "$$(realpath "$$1")"' _ {} \; \
		-exec sh -c 'ln -sf "$$(realpath "$$1")" /usr/local/bin/' _ {} \;

clean:
	set -euo pipefail; \
	find . -maxdepth 1 -type f -not -path "./README.md" -not -path "./Makefile" \
		-exec sh -c 'rm -f "/usr/local/bin/$$(basename "$$1")"' _ {} \;
