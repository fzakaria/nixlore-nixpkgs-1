From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.0 -> 2.4.2
Date: Sat, 19 Jul 2025 11:20:10 +0000
Message-ID: <424181.c3092294683@nixpkgs.nixlore.dev>
In-Reply-To: <424181@nixpkgs.nixlore.dev>
References: <424181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424181#issuecomment-3092294683
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424181`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/16386790131

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- windmill

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- windmill

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---

Error logs: `x86_64-darwin`

deno
<pre>Could not find regex in text:
error: Uncaught (in promise) PermissionDenied: Operation not permitted (os error 1)

---- serve::deno_run_serve_with_unix_socket_from_env stdout ----
command /nix/build/nix-build-deno-2.4.2.drv-0/source/target/x86_64-apple-darwin/release/deno run --allow-read=/nix/build/nix-build-deno-2.4.2.drv-0/.tmpXBK4Hu/listen.sock --allow-write=/nix/build/nix-build-deno-2.4.2.drv-0/.tmpXBK4Hu/listen.sock ./serve/run_serve.ts
command cwd /nix/build/nix-build-deno-2.4.2.drv-0/source/tests/testdata

thread 'serve::deno_run_serve_with_unix_socket_from_env' panicked at tests/integration/serve_tests.rs:334:6:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }

failures:
    js_unit_tests::http_test
    js_unit_tests::remove_test
    serve::deno_run_serve_with_duplicate_env_addr
    serve::deno_run_serve_with_unix_socket_from_env

test result: FAILED. 772 passed; 4 failed; 10 ignored; 0 measured; 53 filtered out; finished in 772.88s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet
