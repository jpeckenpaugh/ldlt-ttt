# ldlt-ttt — common commands.

SHELL := /bin/sh
CARGO ?= cargo

.PHONY: help check test test-release lint fmt fmt-check clippy run demo manual contract version package clean

help:
	@printf '%s\n' \
	  'ldlt-ttt targets:' \
	  '  make check        test + lint' \
	  '  make test         workspace tests' \
	  '  make test-release optimized workspace tests' \
	  '  make lint         fmt check + clippy -D warnings' \
	  '  make fmt          format sources' \
	  '  make fmt-check    verify formatting' \
	  '  make clippy       clippy with warnings denied' \
	  '  make run          interactive match' \
	  '  make demo         scripted best-of-3 match' \
	  '  make manual       generated machine manual' \
	  '  make contract     machine-readable contract' \
	  '  make version      print the core version' \
	  '  make package      core package list + verification' \
	  '  make clean        remove build artifacts'

check: test lint

test:
	$(CARGO) test --workspace

test-release:
	$(CARGO) test --workspace --release

lint: fmt-check clippy

fmt:
	$(CARGO) fmt --all

fmt-check:
	$(CARGO) fmt --all -- --check

clippy:
	$(CARGO) clippy --workspace --all-targets -- -D warnings

run:
	$(CARGO) run -q -p ldlt-ttt-cli -- --rounds 3

demo:
	$(CARGO) run -q -p ldlt-ttt-cli -- --rounds 3 --demo

manual:
	$(CARGO) run -q -p ldlt-ttt-cli -- --manual

contract:
	$(CARGO) run -q -p ldlt-ttt-cli -- --contract

version:
	$(CARGO) run -q -p ldlt-ttt-cli -- --version

package:
	$(CARGO) package -p ldlt-ttt --list
	$(CARGO) package -p ldlt-ttt

clean:
	$(CARGO) clean
