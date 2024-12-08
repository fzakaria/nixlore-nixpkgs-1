From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaq: 1.6.0 -> 2.0.0
Date: Sun, 08 Dec 2024 17:47:50 +0000
Message-ID: <359594.c2526281230@nixpkgs.nixlore.dev>
In-Reply-To: <359594@nixpkgs.nixlore.dev>
References: <359594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359594#issuecomment-2526281230
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 359594`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- jaq

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- jaq

---
```
       > test math_rem ... FAILED
       >
       > failures:
       >
       > ---- math_rem stdout ----
       > thread 'math_rem' panicked at /private/tmp/nix-build-jaq-2.0.0.drv-0/source/jaq-core/src/lib.rs:221:9:
       > assertion failed: out.eq(ys)
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     math_rem
       >
       > test result: FAILED. 20 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s
       >
       > error: test failed, to rerun pass `-p jaq-json --test funs`
```
