From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.1.10 -> 2.2.1
Date: Thu, 20 Feb 2025 08:33:21 +0000
Message-ID: <383596.c2670795793@nixpkgs.nixlore.dev>
In-Reply-To: <383596@nixpkgs.nixlore.dev>
References: <383596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383596#issuecomment-2670795793
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failed, this is log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2zq2l7zpbbv0bv8i4wmbm21qdxfdjcm0-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/deno-2.2.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
/build/source/cli /build/source
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.86
   Compiling unicode-ident v1.0.12
   Compiling libc v0.2.168
   Compiling serde v1.0.217
   Compiling version_check v0.9.4
   Compiling autocfg v1.3.0
   Compiling cfg-if v1.0.0
   Compiling memchr v2.7.4
   Compiling parking_lot_core v0.9.9
   Compiling shlex v1.3.0
   Compiling serde_json v1.0.122
   Compiling once_cell v1.20.2
   Compiling libm v0.2.8
   Compiling typenum v1.17.0
   Compiling byteorder v1.5.0
   Compiling allocator-api2 v0.2.18
   Compiling zerocopy v0.7.32
   Compiling regex-syntax v0.8.3
   Compiling smallvec v1.13.2
   Compiling log v0.4.21
   Compiling equivalent v1.0.1
   Compiling thiserror v2.0.3
   Compiling ahash v0.8.11
   Compiling lock_api v0.4.11
   Compiling num-traits v0.2.19
   Compiling slab v0.4.9
   Compiling generic-array v0.14.7
   Compiling itoa v1.0.14
   Compiling num-bigint v0.4.4
   Compiling either v1.10.0
   Compiling aho-corasick v1.1.3
   Compiling pin-project-lite v0.2.14
   Compiling ppv-lite86 v0.2.17
   Compiling anyhow v1.0.95
   Compiling radium v0.7.0
   Compiling rustc-hash v1.1.0
   Compiling scopeguard v1.2.0
   Compiling bytes v1.9.0
   Compiling minimal-lexical v0.2.1
   Compiling glob v0.3.1
   Compiling ryu v1.0.17
   Compiling stable_deref_trait v1.2.0
   Compiling quote v1.0.37
   Compiling rustversion v1.0.15
   Compiling nom v7.1.3
   Compiling libloading v0.8.5
   Compiling spin v0.9.8
   Compiling syn v2.0.87
   Compiling clang-sys v1.8.1
   Compiling itertools v0.13.0
   Compiling litemap v0.7.3
   Compiling writeable v0.5.5
   Compiling percent-encoding v2.3.1
   Compiling icu_locid_transform_data v1.5.0
   Compiling icu_properties_data v1.5.0
   Compiling icu_normalizer_data v1.5.0
   Compiling utf8_iter v1.0.4
   Compiling write16 v1.0.0
   Compiling utf16_iter v1.0.5
   Compiling crc32fast v1.4.2
   Compiling thiserror v1.0.69
   Compiling futures-core v0.3.31
   Compiling form_urlencoded v1.2.1
   Compiling pkg-config v0.3.30
   Compiling getrandom v0.2.14
   Compiling jobserver v0.1.32
   Compiling rand_core v0.6.4
   Compiling num_cpus v1.16.0
   Compiling cc v1.2.3
   Compiling regex-automata v0.4.6
   Compiling rand_chacha v0.3.1
   Compiling parking_lot v0.12.3
   Compiling signal-hook-registry v1.4.1
   Compiling hashbrown v0.14.5
   Compiling socket2 v0.5.5
   Compiling rand v0.8.5
   Compiling cexpr v0.6.0
   Compiling mio v0.8.11
   Compiling rustix v0.38.34
   Compiling subtle v2.5.0
   Compiling linux-raw-sys v0.4.13
   Compiling futures-sink v0.3.31
   Compiling simd-adler32 v0.3.7
   Compiling prettyplease v0.2.17
   Compiling adler v1.0.2
   Compiling syn v1.0.109
   Compiling futures-channel v0.3.31
   Compiling miniz_oxide v0.7.2
   Compiling pin-utils v0.1.0
   Compiling home v0.5.9
   Compiling bindgen v0.70.1
   Compiling futures-io v0.3.31
   Compiling futures-task v0.3.31
   Compiling lazy_static v1.5.0
   Compiling heck v0.4.1
   Compiling fslock v0.2.1
   Compiling gzip-header v1.0.0
   Compiling memoffset v0.9.1
   Compiling paste v1.0.14
   Compiling az v1.2.1
   Compiling sha1_smol v1.0.0
   Compiling num-integer v0.1.46
   Compiling siphasher v0.3.11
   Compiling stringcase v0.3.0
   Compiling tracing-core v0.1.33
   Compiling phf_shared v0.11.2
   Compiling vcpkg v0.2.15
   Compiling data-encoding v2.5.0
   Compiling ring v0.17.8
   Compiling phf_generator v0.11.2
   Compiling tap v1.0.1
   Compiling outref v0.1.0
   Compiling const-oid v0.9.6
   Compiling simd-abstraction v0.7.1
   Compiling wyz v0.5.1
   Compiling funty v2.0.0
   Compiling regex v1.10.6
   Compiling base64-simd v0.7.0
   Compiling if_chain v1.0.2
   Compiling unicode-id-start v1.2.0
   Compiling crossbeam-utils v0.8.20
   Compiling bitvec v1.0.1
   Compiling synstructure v0.13.1
   Compiling swc_macros_common v0.3.13
   Compiling httparse v1.10.0
   Compiling fnv v1.0.7
   Compiling cmake v0.1.50
   Compiling cpufeatures v0.2.12
   Compiling static_assertions v1.1.0
   Compiling rustls v0.23.11
   Compiling cfg_aliases v0.2.1
   Compiling filetime v0.2.23
   Compiling unicode-width v0.1.13
   Compiling sys_traits v0.1.8
   Compiling Inflector v0.11.4
   Compiling libz-sys v1.1.20
   Compiling http v1.1.0
   Compiling bumpalo v3.16.0
   Compiling psm v0.1.21
   Compiling bit-vec v0.6.3
   Compiling capacity_builder v0.1.3
   Compiling deno_core_icudata v0.74.0
   Compiling cooked-waker v5.0.0
   Compiling bit-set v0.5.3
   Compiling stacker v0.1.15
   Compiling indexmap v1.9.3
   Compiling smartstring v1.0.1
   Compiling termcolor v1.4.1
   Compiling sptr v0.3.2
   Compiling itertools v0.10.5
   Compiling bindgen v0.69.5
   Compiling base64ct v1.6.0
   Compiling axum v0.7.5
   Compiling portable-atomic v1.10.0
   Compiling lazycell v1.3.0
   Compiling tower-service v0.3.3
   Compiling rustls-pki-types v1.8.0
   Compiling http-body v1.0.0
   Compiling semver-parser v0.7.0
   Compiling pem-rfc7468 v0.7.0
   Compiling moka v0.12.10
   Compiling serde_derive v1.0.217
   Compiling zeroize_derive v1.4.2
   Compiling displaydoc v0.2.4
   Compiling zerofrom-derive v0.1.4
   Compiling yoke-derive v0.7.4
   Compiling zerovec-derive v0.10.3
   Compiling tokio-macros v2.2.0
   Compiling icu_provider_macros v1.5.0
   Compiling zerocopy-derive v0.7.32
   Compiling futures-macro v0.3.31
   Compiling thiserror-impl v2.0.3
   Compiling tracing-attributes v0.1.28
   Compiling deno_error_macro v0.5.5
   Compiling zeroize v1.7.0
   Compiling async-trait v0.1.80
   Compiling tokio v1.36.0
   Compiling pin-project-internal v1.1.5
   Compiling thiserror-impl v1.0.69
   Compiling futures-util v0.3.31
   Compiling zerofrom v0.1.4
   Compiling yoke v0.7.4
   Compiling zerovec v0.10.4
   Compiling crypto-common v0.1.6
   Compiling strum_macros v0.25.3
   Compiling proc-macro-rules-macros v0.4.0
   Compiling phf_macros v0.11.2
   Compiling tracing v0.1.41
   Compiling capacity_builder_macros v0.3.0
   Compiling block-buffer v0.10.4
   Compiling tinystr v0.7.6
   Compiling icu_collections v1.5.0
   Compiling digest v0.10.7
   Compiling icu_locid v1.5.0
   Compiling proc-macro-rules v0.4.0
   Compiling der_derive v0.7.3
   Compiling ptr_meta_derive v0.1.4
   Compiling swc_eq_ignore_macros v0.1.4
   Compiling from_variant v0.1.8
   Compiling ast_node v0.9.8
   Compiling icu_provider v1.5.0
   Compiling pin-project v1.1.5
   Compiling string_enum v0.4.4
   Compiling strum v0.25.0
   Compiling is-macro v0.3.5
   Compiling block-padding v0.3.3
   Compiling async-stream-impl v0.3.5
   Compiling inout v0.1.3
   Compiling icu_locid_transform v1.5.0
   Compiling prost-derive v0.13.3
   Compiling futures-executor v0.3.30
   Compiling cipher v0.4.4
   Compiling futures v0.3.30
   Compiling boxed_error v0.2.3
   Compiling sha2 v0.10.8
   Compiling phf v0.11.2
   Compiling hmac v0.12.1
   Compiling aes v0.8.3
   Compiling semver v0.9.0
   Compiling icu_properties v1.5.1
   Compiling base64 v0.21.7
   Compiling rustc_version v0.2.3
   Compiling pbkdf2 v0.12.2
   Compiling salsa20 v0.10.2
   Compiling der v0.7.9
   Compiling password-hash v0.5.0
   Compiling try-lock v0.2.5
   Compiling new_debug_unreachable v1.0.6
   Compiling untrusted v0.9.0
   Compiling unicode-xid v0.2.6
   Compiling want v0.3.1
   Compiling fs3 v0.5.0
   Compiling scrypt v0.11.0
   Compiling cbc v0.1.2
   Compiling deno_unsync v0.4.2
   Compiling tokio-util v0.7.10
   Compiling enum-as-inner v0.6.0
   Compiling async-recursion v1.1.1
   Compiling deno_terminal v0.2.0
   Compiling atomic-waker v1.1.2
   Compiling rayon-core v1.12.1
   Compiling heck v0.5.0
   Compiling semver v1.0.14
   Compiling httpdate v1.0.3
   Compiling spki v0.7.3
   Compiling ptr_meta v0.1.4
   Compiling indexmap v2.3.0
   Compiling bitflags v2.8.0
   Compiling uuid v1.8.0
   Compiling icu_normalizer v1.5.0
   Compiling debugid v0.8.0
   Compiling deno_ops v0.214.0
   Compiling idna_adapter v1.2.0
   Compiling idna v1.0.3
   Compiling bincode v1.3.3
   Compiling url v2.5.4
   Compiling serde_bytes v0.11.14
   Compiling ecow v0.2.3
   Compiling hipstr v0.6.0
   Compiling which v6.0.1
   Compiling sourcemap v8.0.1
   Compiling deno_error v0.5.5
   Compiling deno_path_util v0.3.1
   Compiling wasm_dep_analyzer v0.2.0
   Compiling capacity_builder v0.5.0
   Compiling triomphe v0.1.13
   Compiling h2 v0.4.7
   Compiling hstr v0.2.12
   Compiling pkcs5 v0.7.1
   Compiling cranelift-isle v0.116.1
   Compiling scoped-tls v1.0.1
   Compiling better_scoped_tls v0.1.1
   Compiling pkcs8 v0.10.2
   Compiling swc_atoms v0.6.7
   Compiling swc_allocator v0.1.8
   Compiling sourcemap v9.0.0
   Compiling rustls-webpki v0.102.5
   Compiling swc_visit v0.6.2
   Compiling http-body-util v0.1.2
   Compiling bytemuck_derive v1.8.1
   Compiling quinn-udp v0.5.8
   Compiling adler2 v2.0.0
   Compiling cranelift-codegen-shared v0.116.1
   Compiling target-lexicon v0.13.2
   Compiling base64 v0.22.1
   Compiling swc_common v0.37.5
   Compiling cranelift-codegen-meta v0.116.1
   Compiling miniz_oxide v0.8.4
   Compiling hyper v1.6.0
   Compiling rustc_version v0.4.0
   Compiling v8 v134.4.0
   Compiling fqdn v0.3.4
   Compiling hyper-util v0.1.10
   Compiling num-conv v0.1.0
   Compiling tower-layer v0.3.3
   Compiling time-core v0.1.2
   Compiling time-macros v0.2.18
   Compiling curve25519-dalek v4.1.3
   Compiling libsqlite3-sys v0.30.1
   Compiling strum_macros v0.26.4
   Compiling swc_ecma_transforms_macros v0.5.5
   Compiling naga v24.0.0
   Compiling ash v0.38.0+1.3.281
   Compiling num-bigint-dig v0.8.4
   Compiling cranelift-codegen v0.116.1
   Compiling signal-hook v0.3.17
   Compiling khronos-egl v6.0.0
   Compiling crossbeam-epoch v0.9.18
   Compiling synstructure v0.12.6
   Compiling dashmap v5.5.3
   Compiling encoding_rs v0.8.33
   Compiling sync_wrapper v1.0.1
   Compiling asn1-rs-derive v0.4.0
   Compiling rustls-pemfile v2.1.2
   Compiling prost v0.13.3
   Compiling tokio-stream v0.1.16
   Compiling async-stream v0.3.5
   Compiling signature v2.2.0
   Compiling asn1-rs-impl v0.1.0
   Compiling curve25519-dalek-derive v0.1.1
   Compiling swc_config_macro v0.1.4
   Compiling wgpu-hal v24.0.0
   Compiling ref-cast v1.0.22
   Compiling openssl-probe v0.1.5
   Compiling rustc-hash v2.0.0
   Compiling base16ct v0.2.0
   Compiling denokv_proto v0.9.0
   Compiling rustls-native-certs v0.7.0
   Compiling serdect v0.2.0
   Compiling swc_ecma_ast v0.118.2
   Compiling crossbeam-channel v0.5.12
   Compiling ff v0.13.0
   Compiling dunce v1.0.5
   Compiling tinyvec_macros v0.1.1
   Compiling hashbrown v0.12.3
   Compiling hex v0.4.3
   Compiling tinyvec v1.6.0
   Compiling lcms2-sys v4.0.5
   Compiling group v0.13.0
   Compiling sec1 v0.7.3
   Compiling deno_native_certs v0.3.0
   Compiling rustls-tokio-stream v0.3.0
   Compiling hkdf v0.12.4
   Compiling crypto-bigint v0.5.5
   Compiling lazy-regex-proc_macros v3.1.0
   Compiling ref-cast-impl v1.0.22
   Compiling webpki-roots v0.26.1
   Compiling wgpu-core v24.0.0
   Compiling libffi-sys v2.3.0
   Compiling nom v5.1.3
   Compiling oid-registry v0.6.1
   Compiling mime v0.3.17
   Compiling serde_v8 v0.247.0
   Compiling axum-core v0.4.5
   Compiling tower v0.4.13
   Compiling deno_core v0.338.0
   Compiling elliptic-curve v0.13.8
   Compiling chrono v0.4.37
   Compiling rfc6979 v0.4.0
   Compiling opentelemetry v0.27.0
   Compiling swc_ecma_codegen_macros v0.7.7
   Compiling litrs v0.4.1
   Compiling matchit v0.7.3
   Compiling alloc-no-stdlib v2.0.4
   Compiling typed-arena v2.0.2
   Compiling match_cfg v0.1.0
   Compiling data-url v0.3.1
   Compiling document-features v0.2.10
   Compiling hostname v0.3.1
   Compiling alloc-stdlib v0.2.2
error: failed to run custom build command for `libsqlite3-sys v0.30.1`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libsqlite3-sys-377e06a57289c3e1/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=LIBSQLITE3_SYS_USE_PKG_CONFIG
  cargo:rerun-if-env-changed=LIBSQLITE3_SYS_BUNDLING

  --- stderr
  thread 'main' panicked at /build/deno-2.2.0-vendor/bindgen-0.69.5/lib.rs:622:31:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.so', 'libclang-*.so', 'libclang.so.*', 'libclang-*.so.*'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```
