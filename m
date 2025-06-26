From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.5.0 -> 0.7.0
Date: Thu, 26 Jun 2025 23:18:53 +0000
Message-ID: <415771.c3010569035@nixpkgs.nixlore.dev>
In-Reply-To: <415771@nixpkgs.nixlore.dev>
References: <415771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415771#issuecomment-3010569035
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415771`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15913644620

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mistral-rs

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- mistral-rs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mistral-rs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mistral-rs

---

Error logs: `aarch64-darwin`

mistral-rs
<pre>  cargo::rerun-if-changed=src/metal_kernels/quantized.metal
  cargo::rerun-if-changed=src/metal_kernels/scan.metal
  cargo::rerun-if-changed=src/metal_kernels/sort.metal
  cargo::rerun-if-changed=src/metal_kernels/copy.metal
  cargo::rerun-if-changed=src/metal_kernels/utils.metal
  cargo::rerun-if-changed=src/metal_kernels/bf16.metal
  cargo::rerun-if-changed=src/metal_kernels/scan_impl.metal
  cargo::rerun-if-changed=src/metal_kernels/sort_impl.metal
  cargo::rerun-if-changed=src/metal_kernels/copy_impl.metal
  cargo::rerun-if-changed=build.rs
  cargo:rerun-if-env-changed=MISTRALRS_METAL_PRECOMPILE

  --- stderr
  error: tool 'metal' not found
  error: tool 'metal' not found

  thread 'main' panicked at mistralrs-quant/build.rs:255:25:
  Compiling metal -> air failed. Exit with status: exit status: 1
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
