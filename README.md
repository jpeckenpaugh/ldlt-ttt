# ldlt-ttt

The `ldlt-ttt` repository contains:

- `core/` — the published `ldlt-ttt` crate: a deterministic `no_std`
  best-of-N tic-tac-toe match machine with a self-describing contract.
- `cli/` — the unpublished `ldlt-ttt-cli` reference harness. Binary name: `ttt`.
- `core/tests/` — unit, golden, and exhaustive coverage.

The browser demo and Wasm adapter are intentionally not part of this repository
yet. They can return later as separate consumers.

## Quick start

```sh
make check          # fmt + clippy + tests
make demo           # scripted best-of-3 match
make run            # interactive match
make package        # cargo package list + verification
```

Or directly:

```sh
cargo run -p ldlt-ttt-cli -- --demo
cargo run -p ldlt-ttt-cli -- --rounds 10 --demo
cargo run -p ldlt-ttt-cli
```

The CLI prompts for the number of rounds in interactive mode. It supports
`--rounds N`, `--demo`, `--manual`, `--contract`, `--help`, and `--version`.

## Publishing

Only the core is published:

```text
ldlt-ttt
```

The CLI has `publish = false`. From the repository root:

```sh
cargo package -p ldlt-ttt
cargo publish -p ldlt-ttt --dry-run
cargo publish -p ldlt-ttt
```

## Layout

```text
Cargo.toml          workspace
core/               ldlt-ttt: no_std core, contract, tests, examples
cli/                ldlt-ttt-cli: terminal reference harness
```

## License

MIT — see [LICENSE](LICENSE).
