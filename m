From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.2.12 -> 2.3.3
Date: Thu, 29 May 2025 07:31:54 +0000
Message-ID: <407957.c2918569468@nixpkgs.nixlore.dev>
In-Reply-To: <407957@nixpkgs.nixlore.dev>
References: <407957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407957#issuecomment-2918569468
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407957`
Commit: `56f1678851e0532f1ede16b5d5fb2088d173fd6a`

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- rstudio-server
- rstudioServerWrapper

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

  :fast_forward: 2 packages marked as broken and skipped:

- rstudio-server
- rstudioServerWrapper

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
<pre>thread 'tests::echo::echo_list' panicked at /private/tmp/nix-build-gleam-1.10.0.drv-0/gleam-1.10.0-vendor/insta-1.41.1/src/runtime.rs:721:13:
snapshot assertion for 'echo_list' failed in line 171. Result does not match previous snapshot in allow-duplicates block.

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

test result: FAILED. 1 passed; 11 failed; 0 ignored; 0 measured; 1 filtered out; finished in 14.03s

error: test failed, to rerun pass `-p test-output --lib`</pre>
