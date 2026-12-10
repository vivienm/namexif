set shell := ["bash", "-uc"]

ci: lint audit test

lint: fmt clippy typos

fmt:
    cargo fmt --check

[positional-arguments]
check *args:
    cargo check --all-targets "$@"

[positional-arguments]
clippy *args:
    cargo clippy --all-targets "$@"

[positional-arguments]
test *args:
    cargo test "$@"

[positional-arguments]
doc *args:
    cargo doc --no-deps "$@"

audit:
    cargo audit

typos:
    typos
