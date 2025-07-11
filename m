From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.12.2 -> 0.12.3
Date: Fri, 11 Jul 2025 21:42:26 +0000
Message-ID: <424324.c3063949804@nixpkgs.nixlore.dev>
In-Reply-To: <424324@nixpkgs.nixlore.dev>
References: <424324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424324#issuecomment-3063949804
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424324`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16229913154

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ruff

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ruff

---

Error logs: `x86_64-darwin`

ruff
<pre>────────────┬───────────────────────────────────────────────────────────────────
    0       │-/home/ferris/project/code.py:1:1: E902 Permission denied (os error 13)
    1       │-/home/ferris/project/notebook.ipynb:1:1: E902 Permission denied (os error 13)
    2       │-/home/ferris/project/pyproject.toml:1:1: E902 Permission denied (os error 13)
          0 │+/home/ferris/project/notebook.ipynb:1:1: SyntaxError: Expected a Jupyter Notebook, which must be internally stored as JSON, but this file isn't valid JSON: EOF while parsing a value at line 1 column 0
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread 'commands::check::test::unreadable_files' panicked at /nix/build/nix-build-ruff-0.12.3.drv-5755-3932073055/ruff-0.12.3-vendor/insta-1.43.1/src/runtime.rs:679:13:
snapshot assertion for 'E902_E902.py' failed in line 298
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::check::test::unreadable_files

test result: FAILED. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.69s

error: test failed, to rerun pass `-p ruff --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ruff

---

Error logs: `aarch64-darwin`

ruff
<pre>────────────┬───────────────────────────────────────────────────────────────────
    0       │-/home/ferris/project/code.py:1:1: E902 Permission denied (os error 13)
    1       │-/home/ferris/project/notebook.ipynb:1:1: E902 Permission denied (os error 13)
    2       │-/home/ferris/project/pyproject.toml:1:1: E902 Permission denied (os error 13)
          0 │+/home/ferris/project/notebook.ipynb:1:1: SyntaxError: Expected a Jupyter Notebook, which must be internally stored as JSON, but this file isn't valid JSON: EOF while parsing a value at line 1 column 0
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread 'commands::check::test::unreadable_files' panicked at /nix/build/nix-build-ruff-0.12.3.drv-5332-3570659094/ruff-0.12.3-vendor/insta-1.43.1/src/runtime.rs:679:13:
snapshot assertion for 'E902_E902.py' failed in line 298
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::check::test::unreadable_files

test result: FAILED. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.32s

error: test failed, to rerun pass `-p ruff --lib`</pre>
