SHELL := /bin/bash

PYTHON ?= $(if $(wildcard .venv/bin/python),.venv/bin/python,python3)
PYTHONPATH := src
PY := PYTHONPATH=$(PYTHONPATH) $(PYTHON)

# One font job per weight (each bakes Noto once for both families).
FONT_JOBS ?= 8
WEBFONT_JOBS ?= $(shell getconf _NPROCESSORS_ONLN 2>/dev/null || echo 4)
NPM_PACKAGE_DIR := dist/release/npm
NPM_PUBLISH_FLAGS ?= --access public
NPM_CACHE ?= $(CURDIR)/.npm-cache

.PHONY: all clean \
        font verify-edge-instances \
        webfont \
        release npm-pack npm-publish-dry-run npm-publish

# Default: produce everything publishable.
all: release


# ---------------------------------------------------------------------------
# src/font  —  TTF for both families × all weights
# ---------------------------------------------------------------------------

# Outputs land under dist/ttf/<Family>/. Web delivery goes through
# `make webfont` (subset WOFF2 served via unicode-range), not full WOFF2.
font:
	$(PY) -m font.build --jobs $(FONT_JOBS)

verify-edge-instances:
	$(PY) -m font.build --jobs $(FONT_JOBS) all Thin ExtraBold
	$(PY) -m font.verify_edge_instances


# ---------------------------------------------------------------------------
# src/webfont  —  unicode-range subsetting
# ---------------------------------------------------------------------------

webfont: font
	$(PY) -m webfont.build --all --clean --jobs $(WEBFONT_JOBS)


# ---------------------------------------------------------------------------
# src/release  —  GitHub Release zips, npm package, Pages-hosted mirror
# ---------------------------------------------------------------------------

release: webfont
	$(PY) -m release.build

# Inspect the npm package that will be published (no upload, no tarball).
npm-pack: release
	cd $(NPM_PACKAGE_DIR) && npm_config_cache=$(NPM_CACHE) npm pack --dry-run

# Validate npm publishing without actually uploading.
npm-publish-dry-run: release
	cd $(NPM_PACKAGE_DIR) && npm_config_cache=$(NPM_CACHE) npm publish --dry-run $(NPM_PUBLISH_FLAGS)

# Publish the generated webfont package to npm.
npm-publish: release
	cd $(NPM_PACKAGE_DIR) && npm_config_cache=$(NPM_CACHE) npm publish $(NPM_PUBLISH_FLAGS)


# ---------------------------------------------------------------------------
# Meta
# ---------------------------------------------------------------------------

clean:
	rm -rf dist/
