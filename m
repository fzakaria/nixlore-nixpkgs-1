From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hickory-dns
Date: Sat, 09 Nov 2024 17:32:05 +0000
Message-ID: <354814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354814
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *X*

### Build log
```
nix-shell -p hickory-dns
this derivation will be built:
  /nix/store/j57ya7f6x68pa1v06cv4vcrfrzgr59kv-hickory-dns-0.24.1.drv
these 10 paths will be fetched (63.50 MiB download, 91.16 MiB unpacked):
  /nix/store/5kx8hr8m11milx76y2l64jkl1q1xznf6-auditable-cargo-1.82.0
  /nix/store/sgg3iawfk7jahlsmnlj643sb8xw52jdx-cargo-1.82.0
  /nix/store/ln3l9w9kjsigz0v0nymf1vf5p127aj7k-cargo-auditable-0.6.2
  /nix/store/x1h3wxpapfjxaf7sbyx43x8q87zbng4r-cargo-build-hook.sh
  /nix/store/c327f0gq4bvyqx1p0pl0bhxdncnjwds2-cargo-check-hook.sh
  /nix/store/a5f26v3b6rpwmgyh2n56pxcs3zjy3g64-cargo-install-hook.sh
  /nix/store/hfa9sh548gncijgjwv3z0wm7z6smgqw6-cargo-setup-hook.sh
  /nix/store/mqxlnwlhl5ghy0a47kryb959q8ipa6rp-hickory-dns-0.24.1-vendor.tar.gz
  /nix/store/gmjv8rga649fir4avdyvga22h97d2vw1-rustc-wrapper-1.82.0
  /nix/store/smx4klskxdh4w4f8ld9dilsssr7mzjrf-source
copying path '/nix/store/a5f26v3b6rpwmgyh2n56pxcs3zjy3g64-cargo-install-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/mqxlnwlhl5ghy0a47kryb959q8ipa6rp-hickory-dns-0.24.1-vendor.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/smx4klskxdh4w4f8ld9dilsssr7mzjrf-source' from 'https://cache.nixos.org'...
copying path '/nix/store/ln3l9w9kjsigz0v0nymf1vf5p127aj7k-cargo-auditable-0.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hfa9sh548gncijgjwv3z0wm7z6smgqw6-cargo-setup-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/gmjv8rga649fir4avdyvga22h97d2vw1-rustc-wrapper-1.82.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sgg3iawfk7jahlsmnlj643sb8xw52jdx-cargo-1.82.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5kx8hr8m11milx76y2l64jkl1q1xznf6-auditable-cargo-1.82.0' from 'https://cache.nixos.org'...
copying path '/nix/store/x1h3wxpapfjxaf7sbyx43x8q87zbng4r-cargo-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/c327f0gq4bvyqx1p0pl0bhxdncnjwds2-cargo-check-hook.sh' from 'https://cache.nixos.org'...
building '/nix/store/j57ya7f6x68pa1v06cv4vcrfrzgr59kv-hickory-dns-0.24.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/smx4klskxdh4w4f8ld9dilsssr7mzjrf-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/mqxlnwlhl5ghy0a47kryb959q8ipa6rp-hickory-dns-0.24.1-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/hickory-dns-0.24.1-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 32 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling libc v0.2.153
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.79
   Compiling unicode-ident v1.0.12
   Compiling autocfg v1.1.0
   Compiling futures-core v0.3.28
   Compiling once_cell v1.18.0
   Compiling pin-project-lite v0.2.13
   Compiling futures-io v0.3.28
   Compiling memchr v2.6.3
   Compiling futures-channel v0.3.28
   Compiling futures-sink v0.3.28
   Compiling smallvec v1.13.2
   Compiling futures-task v0.3.28
   Compiling serde v1.0.197
   Compiling futures-util v0.3.28
   Compiling pin-utils v0.1.0
   Compiling tinyvec_macros v0.1.1
   Compiling ppv-lite86 v0.2.17
   Compiling heck v0.4.1
   Compiling value-bag v1.8.1
   Compiling unicode-bidi v0.3.13
   Compiling thiserror v1.0.58
   Compiling base64 v0.21.4
   Compiling bytes v1.5.0
   Compiling percent-encoding v2.3.0
   Compiling async-trait v0.1.78
   Compiling bitflags v1.3.2
   Compiling data-encoding v2.4.0
   Compiling openssl-probe v0.1.5
   Compiling parking_lot_core v0.9.8
   Compiling match_cfg v0.1.0
   Compiling tinyvec v1.6.0
   Compiling scopeguard v1.2.0
   Compiling ipnet v2.8.0
   Compiling linked-hash-map v0.5.6
   Compiling quick-error v1.2.3
   Compiling crossbeam-utils v0.8.16
   Compiling utf8parse v0.2.1
   Compiling lazy_static v1.4.0
   Compiling event-listener v2.5.3
   Compiling version_check v0.9.4
   Compiling form_urlencoded v1.2.0
   Compiling anstyle-parse v0.2.1
   Compiling colorchoice v1.0.0
   Compiling tracing-core v0.1.31
   Compiling log v0.4.21
   Compiling lru-cache v0.1.2
   Compiling nibble_vec v0.1.0
   Compiling fastrand v1.9.0
   Compiling regex-syntax v0.6.29
   Compiling waker-fn v1.1.1
   Compiling io-lifetimes v1.0.11
   Compiling endian-type v0.1.2
   Compiling anstyle v1.0.2
   Compiling regex-syntax v0.7.5
   Compiling anstyle-query v1.0.0
   Compiling rustls-pemfile v1.0.3
   Compiling parking v2.1.1
   Compiling async-lock v2.8.0
   Compiling vcpkg v0.2.15
   Compiling overload v0.1.1
   Compiling strsim v0.10.0
   Compiling pkg-config v0.3.30
   Compiling radix_trie v0.2.1
   Compiling cc v1.0.90
   Compiling zerocopy v0.7.32
   Compiling clap_lex v0.4.1
   Compiling rustix v0.37.23
   Compiling nu-ansi-term v0.46.0
   Compiling slab v0.4.9
   Compiling lock_api v0.4.10
   Compiling rustls-native-certs v0.6.3
   Compiling ahash v0.8.11
   Compiling polling v2.8.0
   Compiling async-io v1.13.0
   Compiling concurrent-queue v2.3.0
   Compiling futures-lite v1.13.0
   Compiling tracing-log v0.1.3
   Compiling thread_local v1.1.8
   Compiling sharded-slab v0.1.4
   Compiling quote v1.0.36
   Compiling linux-raw-sys v0.3.8
   Compiling num-conv v0.1.0
   Compiling allocator-api2 v0.2.16
   Compiling time-core v0.1.2
   Compiling powerfmt v0.2.0
   Compiling fastrand v2.0.1
   Compiling async-task v4.4.1
   Compiling time-macros v0.2.17
   Compiling syn v2.0.53
   Compiling deranged v0.3.11
   Compiling atomic-waker v1.1.2
   Compiling itoa v1.0.9
   Compiling getrandom v0.2.10
   Compiling socket2 v0.5.6
   Compiling unicode-normalization v0.1.23
   Compiling num_cpus v1.16.0
   Compiling mio v0.8.11
   Compiling hostname v0.3.1
   Compiling is-terminal v0.4.12
   Compiling socket2 v0.4.9
   Compiling signal-hook v0.3.17
   Compiling unicode-width v0.1.11
   Compiling resolv-conf v0.7.0
   Compiling anstream v0.3.2
   Compiling rand_core v0.6.4
   Compiling piper v0.2.1
   Compiling console v0.15.7
   Compiling signal-hook-registry v1.4.1
   Compiling hashbrown v0.14.3
   Compiling async-channel v1.9.0
   Compiling async-process v1.7.0
   Compiling rand_chacha v0.3.1
   Compiling parking_lot v0.12.1
   Compiling clap_builder v4.2.7
   Compiling bitflags v2.5.0
   Compiling fallible-streaming-iterator v0.1.9
   Compiling fallible-iterator v0.3.0
   Compiling kv-log-macro v1.0.7
   Compiling rand v0.8.5
   Compiling idna v0.4.0
   Compiling async-executor v1.5.3
   Compiling libsqlite3-sys v0.28.0
   Compiling hashlink v0.9.0
   Compiling regex-automata v0.3.9
   Compiling time v0.3.34
   Compiling hickory-compatibility v0.24.1 (/build/source/tests/compatibility-tests)
   Compiling regex-automata v0.1.10
error[E0282]: type annotations needed for `Box<_>`
  --> /build/hickory-dns-0.24.1-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
   |
83 |     let items = format_items
   |         ^^^^^
...
86 |     Ok(items.into())
   |              ---- type must be known at this point
   |
   = note: this is an inference error on crate `time` caused by an API change in Rust 1.80.0; update `time` to version `>=0.3.35` by calling `cargo update`

   Compiling matchers v0.1.0
For more information about this error, try `rustc --explain E0282`.
error: could not compile `time` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/j57ya7f6x68pa1v06cv4vcrfrzgr59kv-hickory-dns-0.24.1.drv' failed with exit code 101;
       last 25 log lines:
       >    Compiling kv-log-macro v1.0.7
       >    Compiling rand v0.8.5
       >    Compiling idna v0.4.0
       >    Compiling async-executor v1.5.3
       >    Compiling libsqlite3-sys v0.28.0
       >    Compiling hashlink v0.9.0
       >    Compiling regex-automata v0.3.9
       >    Compiling time v0.3.34
       >    Compiling hickory-compatibility v0.24.1 (/build/source/tests/compatibility-tests)
       >    Compiling regex-automata v0.1.10
       > error[E0282]: type annotations needed for `Box<_>`
       >   --> /build/hickory-dns-0.24.1-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
       >    |
       > 83 |     let items = format_items
       >    |         ^^^^^
       > ...
       > 86 |     Ok(items.into())
       >    |              ---- type must be known at this point
       >    |
       >    = note: this is an inference error on crate `time` caused by an API change in Rust 1.80.0; update `time` to version `>=0.3.35` by calling `cargo update`
       >
       >    Compiling matchers v0.1.0
       > For more information about this error, try `rustc --explain E0282`.
       > error: could not compile `time` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/j57ya7f6x68pa1v06cv4vcrfrzgr59kv-hickory-dns-0.24.1.drv'.

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@adamcstephens

### Metadata

nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.6, NixOS, 24.11 (Vicuna), 24.11pre703931.4aa36568d413`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354814
