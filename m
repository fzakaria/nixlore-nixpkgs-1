From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.5.0 -> 0.7.0
Date: Sat, 28 Jun 2025 17:45:00 +0000
Message-ID: <415771.c3015905250@nixpkgs.nixlore.dev>
In-Reply-To: <415771@nixpkgs.nixlore.dev>
References: <415771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415771#issuecomment-3015905250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415771`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15946295737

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
<pre>   Compiling radix_trie v0.2.1
   Compiling tracing-subscriber v0.3.19
   Compiling derive_more v2.0.1
   Compiling minijinja-contrib v2.10.2
   Compiling mistralrs-mcp v0.6.0 (/private/tmp/nix-build-mistral-rs-0.6.0.drv-0/source/mistralrs-mcp)
   Compiling clap v4.5.39
   Compiling lrtable v0.13.10
   Compiling tqdm v0.7.0
   Compiling html2text v0.14.4
   Compiling rubato v0.16.2
   Compiling mistralrs-vision v0.6.0 (/private/tmp/nix-build-mistral-rs-0.6.0.drv-0/source/mistralrs-vision)
error: couldn't read `mistralrs-paged-attn/src/metal/kernels/float8.metal`: No such file or directory (os error 2)
   --> mistralrs-paged-attn/src/metal/kernels/mod.rs:103:44
    |
103 |         file_system.insert("float8.metal", include_str!("float8.metal"));
    |                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^

warning: mistralrs-paged-attn@0.6.0: Skipping Metal kernel precompilation (MISTRALRS_METAL_PRECOMPILE=0)
error: could not compile `mistralrs-paged-attn` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
