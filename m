From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.2.0 -> 0.4.0
Date: Tue, 08 Jul 2025 11:02:41 +0000
Message-ID: <423436.c3048428997@nixpkgs.nixlore.dev>
In-Reply-To: <423436@nixpkgs.nixlore.dev>
References: <423436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423436#issuecomment-3048428997
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423436`
Commit: `66df7f432957c7f60840bf91f235317858a9f266`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- codex

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- codex

---

Error logs: `aarch64-linux`

codex
<pre>   Compiling jiff v0.2.10
   Compiling inventory v0.3.20
   Compiling env_logger v0.11.8
   Compiling tempfile v3.19.1
   Compiling serde_with v3.12.0
   Compiling multimap v0.10.0
   Compiling codex-cli v0.3.0 (/build/source/codex-rs/cli)
error: could not compile `starlark` (lib)

Caused by:
  process didn't exit successfully: `rustc --crate-name starlark --edition=2021 /build/codex-0.3.0-vendor/starlark-0.13.0/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C linker-plugin-lto -C codegen-units=1 --warn=unexpected_cfgs --check-cfg 'cfg(rust_nightly)' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values())' -C metadata=702e459a408d63b9 -C extra-filename=-2c7187368d9c7d1f --out-dir /build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/290idwd3a9c2lyi5mzixyn5qrxmzihzn-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/codex-rs/target/release/deps --extern allocative=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/liballocative-101101e5862f7fca.rmeta --extern anyhow=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-264e0907a743fa2a.rmeta --extern bumpalo=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libbumpalo-9e6e59904c3f4376.rmeta --extern cmp_any=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcmp_any-2273173708fa420f.rmeta --extern debugserver_types=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libdebugserver_types-677e2b75220e9c5e.rmeta --extern derivative=/build/source/codex-rs/target/release/deps/libderivative-aa2b11e72e001d6b.so --extern derive_more=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libderive_more-f6b1badea993f63e.rmeta --extern display_container=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libdisplay_container-11a8e4bea3d517bd.rmeta --extern dupe=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libdupe-cdf6bc21cd49b6a4.rmeta --extern either=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libeither-481593a18709de9b.rmeta --extern erased_serde=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/liberased_serde-a25550f998f624aa.rmeta --extern hashbrown=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libhashbrown-e6076b6ceaebb416.rmeta --extern inventory=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libinventory-5312039613bfcb25.rmeta --extern itertools=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libitertools-1666e0f1bbaa4b38.rmeta --extern maplit=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libmaplit-cdd2237172ae6124.rmeta --extern memoffset=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libmemoffset-1e4ad3b0f460eba8.rmeta --extern num_bigint=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libnum_bigint-dfe870c11d028d66.rmeta --extern num_traits=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libnum_traits-bea184d1bcb4e585.rmeta --extern once_cell=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libonce_cell-cf90c537098ee9fc.rmeta --extern paste=/build/source/codex-rs/target/release/deps/libpaste-01ce7494b9c20ac6.so --extern ref_cast=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libref_cast-eeffe54b5615ac1a.rmeta --extern regex=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libregex-4118758000d115b4.rmeta --extern rustyline=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/librustyline-8cabaae8e7071357.rmeta --extern serde=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libserde-f8c37a080b5cce05.rmeta --extern serde_json=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-650ad8ff7d2c3306.rmeta --extern starlark_derive=/build/source/codex-rs/target/release/deps/libstarlark_derive-adff3f83bdb71c54.so --extern starlark_map=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libstarlark_map-2aa53c7beeb2efca.rmeta --extern starlark_syntax=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libstarlark_syntax-78b75d1e64afe331.rmeta --extern static_assertions=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libstatic_assertions-d104326f55d1a7f2.rmeta --extern strsim=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libstrsim-f88c021c74a3dcbf.rmeta --extern textwrap=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libtextwrap-e6aee252a4ce74a3.rmeta --extern thiserror=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libthiserror-ed85e31c7b8ab4fc.rmeta --cap-lints allow` (signal: 9, SIGKILL: kill)
warning: build failed, waiting for other jobs to finish...

thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `codex-cli` (bin "codex")

Caused by:
  process didn't exit successfully: `/nix/store/k0wm6q3l18wc8wwpd3f486gqxblxggar-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name codex --edition=2024 cli/src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C lto=fat -C codegen-units=1 '--deny=clippy::unwrap_used' '--deny=clippy::expect_used' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values())' -C metadata=27e8a6d3a4e4b4db -C extra-filename=-3a77137f33f90435 --out-dir /build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/290idwd3a9c2lyi5mzixyn5qrxmzihzn-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/codex-rs/target/release/deps --extern anyhow=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-264e0907a743fa2a.rlib --extern clap=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libclap-6f0a93e559d9f7b5.rlib --extern codex_cli=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcodex_cli-09ad8601357e052e.rlib --extern codex_common=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcodex_common-3ca6ecba18f68fdc.rlib --extern codex_core=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcodex_core-82bb40bbf141bf80.rlib --extern codex_exec=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcodex_exec-fdeae9535440ee6f.rlib --extern codex_linux_sandbox=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcodex_linux_sandbox-70f72b49200f98d0.rlib --extern codex_login=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcodex_login-3f5df30119a898e9.rlib --extern codex_mcp_server=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcodex_mcp_server-dfea029876dc3a3d.rlib --extern codex_tui=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libcodex_tui-4ddd7bcae949cdbf.rlib --extern serde_json=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-650ad8ff7d2c3306.rlib --extern tokio=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libtokio-cb8e419c53c32d59.rlib --extern tracing=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libtracing-8a3a2cf8adba27da.rlib --extern tracing_subscriber=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/deps/libtracing_subscriber-bb1d01346d6d0722.rlib -L native=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/build/tree-sitter-116829f9a82a324d/out -L native=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/build/tree-sitter-bash-52587ae9a5921816/out -L native=/nix/store/62q1diax2vlil01yjhmlk92pqsczxshh-openssl-3.4.1/lib -L native=/build/source/codex-rs/target/aarch64-unknown-linux-gnu/release/build/onig_sys-ec3af814027bdcc8/out` (exit status: 101)</pre>
