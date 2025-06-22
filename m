From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.13.12 -> 0.13.14
Date: Sun, 22 Jun 2025 16:55:53 +0000
Message-ID: <419036.c2994320864@nixpkgs.nixlore.dev>
In-Reply-To: <419036@nixpkgs.nixlore.dev>
References: <419036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419036#issuecomment-2994320864
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419036`
Commit: `8ee2364329931d239219e9cb681e4585431f3d8b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tinymist
- vscode-extensions.myriad-dreamin.tinymist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tinymist
- vscode-extensions.myriad-dreamin.tinymist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- tinymist
- vscode-extensions.myriad-dreamin.tinymist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- tinymist
- vscode-extensions.myriad-dreamin.tinymist

---

Error logs: `x86_64-linux`

tinymist
<pre>test jump::tests::test ... ok
test analysis::expr_tests::docs ... ok
test analysis::lint_tests::test ... ok
test completion::tests::test_base ... ok

failures:

---- docs::package::tests::fletcher stdout ----

thread 'docs::package::tests::fletcher' panicked at crates/tinymist-query/src/docs/package.rs:358:57:
called `Result::unwrap()` on an `Err` value: NetworkFailed(Some("error sending request for url (https://packages.typst.org/preview/fletcher-0.5.8.tar.gz)"))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    docs::package::tests::fletcher

test result: FAILED. 23 passed; 1 failed; 0 ignored; 0 measured; 15 filtered out; finished in 0.29s

error: test failed, to rerun pass `-p tinymist-query --lib`</pre>

---

Error logs: `aarch64-linux`

tinymist
<pre>test jump::tests::test ... ok
test analysis::lint_tests::test ... ok
test analysis::expr_tests::docs ... ok
test completion::tests::test_base ... ok

failures:

---- docs::package::tests::fletcher stdout ----

thread 'docs::package::tests::fletcher' panicked at crates/tinymist-query/src/docs/package.rs:358:57:
called `Result::unwrap()` on an `Err` value: NetworkFailed(Some("error sending request for url (https://packages.typst.org/preview/fletcher-0.5.8.tar.gz)"))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    docs::package::tests::fletcher

test result: FAILED. 23 passed; 1 failed; 0 ignored; 0 measured; 15 filtered out; finished in 0.65s

error: test failed, to rerun pass `-p tinymist-query --lib`</pre>

---

Error logs: `x86_64-darwin`

tinymist
<pre>test jump::tests::test ... ok
test signature_help::tests::test ... ok
test docs::package::tests::fletcher ... FAILED
test completion::tests::test_base ... ok

failures:

---- docs::package::tests::fletcher stdout ----

thread 'docs::package::tests::fletcher' panicked at crates/tinymist-query/src/docs/package.rs:358:57:
called `Result::unwrap()` on an `Err` value: NetworkFailed(Some("error sending request for url (https://packages.typst.org/preview/fletcher-0.5.8.tar.gz)"))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    docs::package::tests::fletcher

test result: FAILED. 23 passed; 1 failed; 0 ignored; 0 measured; 15 filtered out; finished in 0.27s

error: test failed, to rerun pass `-p tinymist-query --lib`</pre>

---

Error logs: `aarch64-darwin`

tinymist
<pre>test on_enter::tests::prepare ... ok
test signature_help::tests::test ... ok
test jump::tests::test ... ok
test completion::tests::test_base ... ok

failures:

---- docs::package::tests::fletcher stdout ----

thread 'docs::package::tests::fletcher' panicked at crates/tinymist-query/src/docs/package.rs:358:57:
called `Result::unwrap()` on an `Err` value: NetworkFailed(Some("error sending request for url (https://packages.typst.org/preview/fletcher-0.5.8.tar.gz)"))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    docs::package::tests::fletcher

test result: FAILED. 23 passed; 1 failed; 0 ignored; 0 measured; 15 filtered out; finished in 0.16s

error: test failed, to rerun pass `-p tinymist-query --lib`</pre>
