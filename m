From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.3.7 -> 2.4.0
Date: Wed, 02 Jul 2025 14:57:53 +0000
Message-ID: <421744.c3028200219@nixpkgs.nixlore.dev>
In-Reply-To: <421744@nixpkgs.nixlore.dev>
References: <421744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421744#issuecomment-3028200219
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421744`
Commit: `1e968849c167dd400b51e2d87083d19242c1c315`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- gleam

  :white_check_mark: 7 packages built:

- deno
- era
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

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

gleam
<pre>thread 'tests::echo::echo_bool' panicked at /nix/var/nix/builds/nix-build-gleam-1.11.1.drv-0/gleam-1.11.1-vendor/insta-1.41.1/src/runtime.rs:721:13:
snapshot assertion for 'echo_bool' failed in line 134. Result does not match previous snapshot in allow-duplicates block.

failures:
    tests::echo::echo_bitarray
    tests::echo::echo_bool
    tests::echo::echo_custom_type
    tests::echo::echo_float
    tests::echo::echo_function
    tests::echo::echo_importing_module_named_inspect
    tests::echo::echo_int
    tests::echo::echo_list
    tests::echo::echo_nil
    tests::echo::echo_string
    tests::echo::echo_tuple

test result: FAILED. 1 passed; 11 failed; 0 ignored; 0 measured; 1 filtered out; finished in 15.61s

error: test failed, to rerun pass `-p test-output --lib`</pre>
