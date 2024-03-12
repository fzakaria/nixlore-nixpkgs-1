From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spotify-tui
Date: Tue, 12 Mar 2024 02:06:17 +0000
Message-ID: <295198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295198
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build spotify-tui-0.25.0

### Build log
```
﻿﻿﻿@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/1k7dlfa29rjc1zwi5hm1s22c9n221b9q-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
patching file src/senum.rs
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-spotify-tui-0.25.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-spotify-tui-0.25.0.drv-0/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_AARCH64_APPLE_DARWIN=/nix/store/0m04cmy32vs1686pzjqajsh50arbv8m4-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/0m04cmy32vs1686pzjqajsh50arbv8m4-clang-wrapper-16.0.6/bi>
   Compiling libc v0.2.144
   Compiling autocfg v1.1.0
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.56
   Compiling unicode-ident v1.0.8
   Compiling quote v1.0.27
   Compiling memchr v2.5.0
   Compiling log v0.4.17
   Compiling syn v1.0.109
   Compiling bitflags v1.2.1
   Compiling futures-core v0.3.28
   Compiling cfg-if v0.1.10
   Compiling core-foundation-sys v0.8.4
   Compiling lazy_static v1.4.0
   Compiling slab v0.4.8
   Compiling pin-project-lite v0.2.9
   Compiling fnv v1.0.7
   Compiling futures-sink v0.3.28
   Compiling futures-task v0.3.28
   Compiling futures-channel v0.3.28
   Compiling autocfg v0.1.8
   Compiling bytes v0.5.6
   Compiling rand_core v0.4.2
   Compiling futures-util v0.3.28
   Compiling version_check v0.9.4
   Compiling proc-macro2 v0.4.30
   Compiling num-traits v0.2.15
   Compiling unicase v2.6.0
   Compiling itoa v1.0.6
   Compiling futures-io v0.3.28
   Compiling byteorder v1.4.3
   Compiling pin-utils v0.1.0
   Compiling adler v1.0.2
   Compiling io-lifetimes v1.0.10
   Compiling syn v2.0.15
   Compiling pin-project-lite v0.1.12
   Compiling unicode-xid v0.1.0
   Compiling num-integer v0.1.45
   Compiling indexmap v1.9.3
   Compiling rustix v0.37.13
   Compiling syn v0.15.44
   Compiling serde v1.0.163
   Compiling once_cell v1.17.1
   Compiling tinyvec_macros v0.1.1
   Compiling tinyvec v1.6.0
   Compiling quote v0.6.13
   Compiling bytes v1.4.0
   Compiling tracing-core v0.1.31
   Compiling hashbrown v0.12.3
   Compiling signal-hook-registry v1.4.1
   Compiling iovec v0.1.4
   Compiling net2 v0.2.38
   Compiling mio v0.6.23
   Compiling num_cpus v1.15.0
   Compiling core-foundation v0.9.3
   Compiling errno v0.3.1
   Compiling http v0.2.9
   Compiling unicode-normalization v0.1.22
   Compiling tracing v0.1.37
   Compiling security-framework-sys v2.8.0
   Compiling rand_core v0.3.1
   Compiling cc v1.0.79
   Compiling native-tls v0.2.11
   Compiling httparse v1.8.0
   Compiling mio-uds v0.6.8
   Compiling strsim v0.7.0
   Compiling ident_case v1.0.1
   Compiling fastrand v1.9.0
   Compiling thiserror v1.0.40
   Compiling unicode-bidi v0.3.13
   Compiling security-framework v2.3.1
   Compiling backtrace v0.3.67
   Compiling lock_api v0.4.9
   Compiling tempfile v3.5.0
   Compiling miniz_oxide v0.4.4
   Compiling percent-encoding v2.2.0
   Compiling gimli v0.27.2
   Compiling failure_derive v0.1.8
   Compiling crc32fast v1.3.2
   Compiling parking_lot_core v0.8.6
   Compiling ryu v1.0.13
   Compiling adler32 v1.2.0
   Compiling unicode-xid v0.2.4
   Compiling signal-hook v0.3.15
   Compiling try-lock v0.2.4
   Compiling want v0.3.0
   Compiling form_urlencoded v1.1.0
   Compiling mime_guess v2.0.4
   Compiling http-body v0.3.1
   Compiling malloc_buf v0.0.6
   Compiling socket2 v0.3.19
   Compiling darling_core v0.9.0
   Compiling miniz_oxide v0.6.2
   Compiling object v0.30.3
   Compiling aho-corasick v1.0.1
   Compiling futures-macro v0.3.28
   Compiling serde_derive v1.0.163
   Compiling thiserror-impl v1.0.40
   Compiling synstructure v0.12.6
   Compiling rand_pcg v0.1.2
   Compiling rand_chacha v0.1.1
   Compiling num-iter v0.1.43
   Compiling num-rational v0.3.2
   Compiling instant v0.1.12
   Compiling rustc-demangle v0.1.23
   Compiling regex-syntax v0.7.1
   Compiling tower-service v0.3.2
   Compiling addr2line v0.19.0
   Compiling darling_macro v0.9.0
   Compiling itoa v0.4.8
   Compiling either v1.8.1
   Compiling serde_json v1.0.96
   Compiling tokio-macros v0.2.6
   Compiling pin-project-internal v1.0.12
   Compiling scopeguard v1.1.0
   Compiling httpdate v0.3.2
   Compiling smallvec v1.10.0
   Compiling darling v0.9.0
   Compiling tokio v0.2.25
   Compiling objc v0.2.7
   Compiling pin-project v1.0.12
   Compiling tracing-futures v0.2.5
   Compiling miniz_oxide v0.3.7
   Compiling deflate v0.8.6
   Compiling regex v1.8.1
   Compiling idna v0.3.0
   Compiling bytes v0.4.12
   Compiling futures-executor v0.3.28
   Compiling futures v0.3.28
   Compiling atty v0.2.14
   Compiling getrandom v0.2.9
   Compiling mio v0.7.14
   Compiling rand v0.6.5
   Compiling unicode-width v0.1.10
   Compiling jpeg-decoder v0.1.22
   Compiling mime v0.3.17
   Compiling matches v0.1.10
   Compiling weezl v0.1.7
   Compiling derive_builder v0.7.2
   Compiling quick-error v1.2.3
   Compiling foreign-types-shared v0.1.1
   Compiling foreign-types v0.3.2
   Compiling humantime v1.3.0
   Compiling tiff v0.6.1
   Compiling signal-hook-mio v0.2.3
   Compiling idna v0.1.5
   Compiling rand_core v0.6.4
   Compiling url v2.3.1
   Compiling failure v0.1.8
   Compiling png v0.16.8
   Compiling objc_id v0.1.1
   Compiling tokio-util v0.3.1
   Compiling h2 v0.2.7
   Compiling tokio-tls v0.3.1
   Compiling serde_urlencoded v0.7.1
   Compiling tokio-socks v0.3.0
   Compiling derive_builder_core v0.5.0
   Compiling parking_lot v0.11.2
   Compiling rand_isaac v0.1.1
   Compiling rand_xorshift v0.1.1
   Compiling rand_hc v0.1.0
   Compiling time v0.1.45
   Compiling rand_jitter v0.1.4
   Compiling rand_os v0.1.3
   Compiling iana-time-zone v0.1.56
   Compiling encoding_rs v0.8.32
   Compiling anyhow v1.0.71
   Compiling linked-hash-map v0.5.6
   Compiling base64 v0.13.1
   Compiling color_quant v1.1.0
   Compiling rustc-serialize v0.3.24
   Compiling ppv-lite86 v0.2.17
   Compiling ipnet v2.7.2
   Compiling block v0.1.6
   Compiling bytemuck v1.13.1
error[E0310]: the parameter type `T` may not live long enough
    --> /private/tmp/nix-build-spotify-tui-0.25.0.drv-0/cargo-vendor-dir/rustc-serialize-0.3.24/src/serialize.rs:1155:5
     |
1155 |     fn decode<D: Decoder>(d: &mut D) -> Result<Cow<'static, T>, D::Error> {
     |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     |     |
     |     the parameter type `T` must be valid for the static lifetime...
     |     ...so that the type `T` will meet its required lifetime bounds...
     |
note: ...that is required by this bound
    --> /private/tmp/nix-build-rustc-1.76.0.drv-0/rustc-1.76.0-src/library/alloc/src/borrow.rs:180:30
help: consider adding an explicit lifetime bound
     |
1151 | impl<'a, T: ?Sized + 'static> Decodable for Cow<'a, T>
     |                    +++++++++

   Compiling termcolor v1.2.0
   Compiling percent-encoding v1.0.1
   Compiling url v1.7.2
   Compiling image v0.23.14
   Compiling env_logger v0.6.2
For more information about this error, try `rustc --explain E0310`.
error: could not compile `rustc-serialize` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...

```
### Additional context

I see the package is basically abandoned upstream, should we just remove it?

### Notify maintainers
@jwijenbergh

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
🔨 Welcome to khanelinix
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/khaneliman/.nix-defexpr/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295198
