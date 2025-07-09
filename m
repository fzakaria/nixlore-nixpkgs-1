From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: init at 1.1.0
Date: Wed, 09 Jul 2025 14:25:52 +0000
Message-ID: <423741.c3052878599@nixpkgs.nixlore.dev>
In-Reply-To: <423741@nixpkgs.nixlore.dev>
References: <423741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423741#issuecomment-3052878599
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423741`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16171750960

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423741-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g53ivy1g1wb49b6jysdmnnhcjks4v0bk-somo-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-423741-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v2q069fwqzxfmgfpbbb86yg4vmh11yzv-somo-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- somo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- somo

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- somo

---

Error logs: `x86_64-darwin`

somo
<pre>   Compiling derive_builder v0.20.2
error: failed to run custom build command for `netstat2 v0.11.1`

Caused by:
  process didn't exit successfully: `/nix/build/nix-build-somo-1.1.0.drv-0/source/target/release/build/netstat2-3c3eb73d101d83e4/build-script-build` (exit status: 101)
  --- stderr

  thread 'main' panicked at /nix/build/nix-build-somo-1.1.0.drv-0/somo-1.1.0-vendor/bindgen-0.71.1/lib.rs:604:27:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: failed to run custom build command for `libproc v0.14.10`

Caused by:
  process didn't exit successfully: `/nix/build/nix-build-somo-1.1.0.drv-0/source/target/release/build/libproc-6f5538afe3b2ee53/build-script-build` (exit status: 101)
  --- stderr

  thread 'main' panicked at /nix/build/nix-build-somo-1.1.0.drv-0/somo-1.1.0-vendor/bindgen-0.70.1/lib.rs:622:27:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- somo

---

Error logs: `aarch64-darwin`

somo
<pre>   Compiling unicode-segmentation v1.12.0
   Compiling num-modular v0.6.1
   Compiling once_cell v1.21.3
   Compiling itoa v1.0.15
   Compiling ryu v1.0.20
   Compiling num-derive v0.3.3
   Compiling num-order v1.2.0
   Compiling minimad v0.9.1
   Compiling newline-converter v0.2.2
   Compiling crossbeam v0.8.4
error: failed to run custom build command for `libproc v0.14.10`

Caused by:
  process didn't exit successfully: `/nix/build/nix-build-somo-1.1.0.drv-0/source/target/release/build/libproc-04920082b20dfa4e/build-script-build` (exit status: 101)
  --- stderr

  thread 'main' panicked at /nix/build/nix-build-somo-1.1.0.drv-0/somo-1.1.0-vendor/bindgen-0.70.1/lib.rs:622:27:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
