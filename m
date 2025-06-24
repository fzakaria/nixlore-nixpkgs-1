From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.5.0 -> 0.7.0
Date: Tue, 24 Jun 2025 16:26:12 +0000
Message-ID: <415771.c3001134689@nixpkgs.nixlore.dev>
In-Reply-To: <415771@nixpkgs.nixlore.dev>
References: <415771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415771#issuecomment-3001134689
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415771`
Commit: `3a4629e28ea09cf5a4e44001a126b98e3456e29a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mistral-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mistral-rs

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- mistral-rs

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mistral-rs

---

Error logs: `aarch64-darwin`

mistral-rs
<pre>  cargo::rerun-if-changed=src/metal_kernels/hqq_dequantize.metal
  cargo::rerun-if-changed=src/metal_kernels/quantized.metal
  cargo::rerun-if-changed=src/metal_kernels/scan.metal
  cargo::rerun-if-changed=src/metal_kernels/sort.metal
  cargo::rerun-if-changed=src/metal_kernels/copy.metal
  cargo::rerun-if-changed=src/metal_kernels/utils.metal
  cargo::rerun-if-changed=src/metal_kernels/bf16.metal
  cargo::rerun-if-changed=src/metal_kernels/scan_impl.metal
  cargo::rerun-if-changed=src/metal_kernels/sort_impl.metal
  cargo::rerun-if-changed=src/metal_kernels/copy_impl.metal
  cargo::rerun-if-changed=build.rs

  --- stderr
  error: tool 'metal' not found
  error: tool 'metal' not found

  thread 'main' panicked at mistralrs-quant/build.rs:237:25:
  Compiling metal -> air failed. Exit with status: exit status: 1
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
