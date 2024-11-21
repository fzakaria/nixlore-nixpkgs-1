From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.0.6 -> 2.1.1
Date: Thu, 21 Nov 2024 17:26:29 +0000
Message-ID: <357942.c2491847403@nixpkgs.nixlore.dev>
In-Reply-To: <357942@nixpkgs.nixlore.dev>
References: <357942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357942#issuecomment-2491847403
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failed with this, I'll fix later (I need to sleep)
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p1hawvj277ndcj5lph8bjxx6arf56y8c-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/lardjxpdq59dy1sdxyczcgwxx9pa7566-deno-2.1.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation deno-2.1.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '.cargo/config.toml')
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/deno-2.1.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
/build/source/cli /build/source
cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.86
   Compiling unicode-ident v1.0.12
   Compiling libc v0.2.153
   Compiling version_check v0.9.4
   Compiling serde v1.0.205
   Compiling autocfg v1.3.0
   Compiling cfg-if v1.0.0
   Compiling once_cell v1.19.0
   Compiling memchr v2.7.4
   Compiling libm v0.2.8
   Compiling parking_lot_core v0.9.9
   Compiling serde_json v1.0.122
   Compiling typenum v1.17.0
   Compiling byteorder v1.5.0
   Compiling thiserror v1.0.64
   Compiling allocator-api2 v0.2.18
   Compiling ppv-lite86 v0.2.17
   Compiling regex-syntax v0.8.3
   Compiling itoa v1.0.11
   Compiling equivalent v1.0.1
   Compiling anyhow v1.0.86
   Compiling radium v0.7.0
   Compiling log v0.4.21
   Compiling either v1.10.0
   Compiling pin-project-lite v0.2.14
   Compiling smallvec v1.13.2
   Compiling zerocopy v0.7.32
   Compiling ryu v1.0.17
   Compiling rustc-hash v1.1.0
   Compiling scopeguard v1.2.0
   Compiling itertools v0.13.0
   Compiling syn v1.0.109
   Compiling ahash v0.8.11
   Compiling generic-array v0.14.7
   Compiling percent-encoding v2.3.1
   Compiling tinyvec_macros v0.1.1
   Compiling minimal-lexical v0.2.1
   Compiling num-traits v0.2.18
   Compiling lock_api v0.4.11
   Compiling slab v0.4.9
   Compiling num-bigint v0.4.4
   Compiling tinyvec v1.6.0
   Compiling bytes v1.6.0
   Compiling rustversion v1.0.15
   Compiling futures-core v0.3.30
   Compiling unicode-bidi v0.3.15
   Compiling simd-adler32 v0.3.7
   Compiling aho-corasick v1.1.3
   Compiling nom v7.1.3
   Compiling crc32fast v1.4.2
   Compiling subtle v2.5.0
   Compiling futures-sink v0.3.30
   Compiling glob v0.3.1
   Compiling adler v1.0.2
   Compiling form_urlencoded v1.2.1
   Compiling miniz_oxide v0.7.2
   Compiling quote v1.0.37
   Compiling rustix v0.38.32
   Compiling linux-raw-sys v0.4.13
   Compiling syn v2.0.87
   Compiling futures-channel v0.3.30
   Compiling libloading v0.8.5
   Compiling futures-task v0.3.30
   Compiling pkg-config v0.3.30
   Compiling unicode-normalization v0.1.23
   Compiling pin-utils v0.1.0
   Compiling futures-io v0.3.30
   Compiling clang-sys v1.8.1
   Compiling prettyplease v0.2.17
   Compiling siphasher v0.3.11
   Compiling home v0.5.9
   Compiling spin v0.9.8
   Compiling bindgen v0.70.1
   Compiling heck v0.4.1
   Compiling shlex v1.3.0
   Compiling gzip-header v1.0.0
   Compiling memoffset v0.9.1
   Compiling phf_shared v0.11.2
   Compiling sha1_smol v1.0.0
   Compiling paste v1.0.14
   Compiling idna v0.4.0
   Compiling num-integer v0.1.46
   Compiling getrandom v0.2.14
   Compiling jobserver v0.1.32
   Compiling num_cpus v1.16.0
   Compiling signal-hook-registry v1.4.1
   Compiling socket2 v0.5.5
   Compiling rand_core v0.6.4
   Compiling fslock v0.2.1
   Compiling cc v1.0.106
   Compiling rand_chacha v0.3.1
   Compiling regex-automata v0.4.6
   Compiling parking_lot v0.12.3
   Compiling hashbrown v0.14.5
   Compiling mio v0.8.11
   Compiling rand v0.8.5
   Compiling tracing-core v0.1.32
   Compiling cexpr v0.6.0
   Compiling data-encoding v2.5.0
   Compiling vcpkg v0.2.15
   Compiling stringcase v0.3.0
   Compiling tap v1.0.1
   Compiling const-oid v0.9.6
   Compiling outref v0.1.0
   Compiling simd-abstraction v0.7.1
   Compiling wyz v0.5.1
   Compiling funty v2.0.0
   Compiling if_chain v1.0.2
   Compiling base64-simd v0.7.0
   Compiling unicode-id-start v1.2.0
   Compiling lazy_static v1.5.0
   Compiling phf_generator v0.11.2
   Compiling cpufeatures v0.2.12
   Compiling cmake v0.1.50
   Compiling static_assertions v1.1.0
   Compiling unicode-width v0.1.13
   Compiling indexmap v1.9.3
   Compiling fnv v1.0.7
   Compiling httparse v1.8.0
   Compiling new_debug_unreachable v1.0.6
   Compiling crossbeam-utils v0.8.20
   Compiling bit-vec v0.6.3
   Compiling smartstring v1.0.1
   Compiling bitvec v1.0.1
   Compiling stable_deref_trait v1.2.0
   Compiling bumpalo v3.16.0
   Compiling termcolor v1.4.1
   Compiling bit-set v0.5.3
   Compiling rustls v0.23.11
   Compiling deno_core_icudata v0.74.0
   Compiling cooked-waker v5.0.0
   Compiling base64ct v1.6.0
   Compiling http v1.1.0
   Compiling scoped-tls v1.0.1
   Compiling better_scoped_tls v0.1.1
   Compiling swc_visit v0.6.2
   Compiling libz-sys v1.1.20
   Compiling ring v0.17.8
   Compiling psm v0.1.21
   Compiling stacker v0.1.15
   Compiling pem-rfc7468 v0.7.0
   Compiling password-hash v0.5.0
   Compiling base64 v0.21.7
   Compiling unicode-xid v0.2.4
   Compiling rustls-pki-types v1.8.0
   Compiling semver v1.0.14
   Compiling tower-service v0.3.2
   Compiling tower-layer v0.3.3
   Compiling libsqlite3-sys v0.30.0
   Compiling regex v1.10.6
   Compiling try-lock v0.2.5
   Compiling cfg_aliases v0.1.1
   Compiling hashbrown v0.12.3
   Compiling http-body v1.0.0
   Compiling rustc_version v0.4.0
   Compiling want v0.3.1
   Compiling Inflector v0.11.4
   Compiling num-conv v0.1.0
   Compiling time-core v0.1.2
   Compiling semver-parser v0.7.0
   Compiling httpdate v1.0.3
   Compiling untrusted v0.9.0
   Compiling curve25519-dalek v4.1.3
   Compiling time-macros v0.2.18
   Compiling deno_terminal v0.2.0
   Compiling semver v0.9.0
   Compiling base64 v0.22.1
   Compiling fqdn v0.3.4
   Compiling ash v0.37.3+1.3.251
   Compiling khronos-egl v6.0.0
   Compiling typed-arena v2.0.2
   Compiling num-bigint-dig v0.8.4
   Compiling rustc_version v0.2.3
   Compiling swc_macros_common v0.3.13
   Compiling synstructure v0.12.6
   Compiling base16ct v0.2.0
   Compiling fs3 v0.5.0
   Compiling wgpu-hal v0.21.1
   Compiling ff v0.13.0
   Compiling axum v0.7.5
   Compiling denokv_proto v0.8.4
   Compiling unicode-id v0.3.4
   Compiling ryu-js v1.0.1
   Compiling bitflags v1.3.2
   Compiling rayon-core v1.12.1
   Compiling group v0.13.0
   Compiling data-url v0.3.0
   Compiling rustls-pemfile v2.1.2
   Compiling synstructure v0.13.1
   Compiling wgpu-core v0.21.1
   Compiling libffi-sys v2.3.0
   Compiling zstd-sys v2.0.10+zstd.1.5.6
   Compiling nom v5.1.3
   Compiling proc-macro-error-attr v1.0.4
   Compiling oid-registry v0.6.1
   Compiling utf8parse v0.2.1
   Compiling ref-cast v1.0.22
   Compiling alloc-no-stdlib v2.0.4
   Compiling openssl-probe v0.1.5
   Compiling monch v0.5.0
   Compiling match_cfg v0.1.0
   Compiling alloc-stdlib v0.2.2
   Compiling hostname v0.3.1
   Compiling rustls-native-certs v0.7.0
   Compiling proc-macro-error v1.0.4
   Compiling quick-error v1.2.3
   Compiling linked-hash-map v0.5.6
   Compiling litrs v0.4.1
   Compiling ipnet v2.9.0
   Compiling fixedbitset v0.4.2
   Compiling resolv-conf v0.7.0
   Compiling deno_native_certs v0.3.0
   Compiling brotli-decompressor v4.0.1
   Compiling lru-cache v0.1.2
   Compiling webpki-roots v0.26.1
   Compiling powerfmt v0.2.0
   Compiling winapi v0.3.9
   Compiling deranged v0.3.11
   Compiling encoding_rs v0.8.33
   Compiling libloading v0.7.4
   Compiling opaque-debug v0.3.1
   Compiling document-features v0.2.8
   Compiling pathdiff v0.2.1
   Compiling utf-8 v0.7.6
   Compiling hex v0.4.3
   Compiling mime v0.3.17
   Compiling brotli v6.0.0
   Compiling crossbeam-epoch v0.9.18
   Compiling time v0.3.36
   Compiling codespan-reporting v0.11.1
   Compiling dashmap v5.5.3
   Compiling hashlink v0.9.1
   Compiling ptr_meta_derive v0.1.4
   Compiling asn1-rs-derive v0.4.0
   Compiling asn1-rs-impl v0.1.0
   Compiling dynasm v1.2.3
   Compiling num-iter v0.1.44
   Compiling rusticata-macros v4.1.0
   Compiling ptr_meta v0.1.4
   Compiling phf_shared v0.10.0
   Compiling sync_wrapper v1.0.1
   Compiling swc_bundler v0.237.0
   Compiling serde_derive v1.0.205
   Compiling zeroize_derive v1.4.2
   Compiling thiserror-impl v1.0.64
   Compiling zerocopy-derive v0.7.32
   Compiling futures-macro v0.3.30
   Compiling tokio-macros v2.2.0
   Compiling tracing-attributes v0.1.27
   Compiling pin-project-internal v1.1.5
   Compiling async-trait v0.1.80
   Compiling proc-macro-rules-macros v0.4.0
   Compiling strum_macros v0.25.3
   Compiling phf_macros v0.11.2
   Compiling zeroize v1.7.0
   Compiling der_derive v0.7.3
   Compiling tokio v1.36.0
   Compiling futures-util v0.3.30
   Compiling proc-macro-rules v0.4.0
   Compiling from_variant v0.1.8
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling swc_eq_ignore_macros v0.1.4
   Compiling digest v0.10.7
   Compiling ast_node v0.9.8
   Compiling string_enum v0.4.4
   Compiling pin-project v1.1.5
   Compiling is-macro v0.3.5
   Compiling block-padding v0.3.3
   Compiling phf v0.11.2
   Compiling inout v0.1.3
   Compiling wasm_dep_analyzer v0.1.0
   Compiling tracing v0.1.40
   Compiling cipher v0.4.4
   Compiling sha2 v0.10.8
   Compiling hmac v0.12.1
   Compiling aes v0.8.3
   Compiling pbkdf2 v0.12.2
   Compiling salsa20 v0.10.2
   Compiling der v0.7.9
   Compiling cbc v0.1.2
   Compiling strum v0.25.0
   Compiling scrypt v0.11.0
   Compiling deno_ops v0.197.0
   Compiling enum-as-inner v0.6.0
   Compiling prost-derive v0.13.3
   Compiling swc_ecma_transforms_macros v0.5.5
   Compiling async-stream-impl v0.3.5
   Compiling swc_config_macro v0.1.4
   Compiling signature v2.2.0
   Compiling displaydoc v0.2.4
   Compiling rustls-webpki v0.102.5
   Compiling curve25519-dalek-derive v0.1.1
   Compiling hkdf v0.12.4
   Compiling sha1 v0.10.6
   Compiling crypto-bigint v0.5.5
   Compiling boxed_error v0.2.2
   Compiling spki v0.7.3
   Compiling swc_ecma_codegen_macros v0.7.7
   Compiling pkcs5 v0.7.1
   Compiling rfc6979 v0.4.0
   Compiling lazy-regex-proc_macros v3.1.0
   Compiling pkcs8 v0.10.2
   Compiling zerofrom-derive v0.1.4
   Compiling swc_visit_macros v0.5.13
   Compiling futures-executor v0.3.30
   Compiling http-body-util v0.1.2
   Compiling futures v0.3.30
   Compiling prost v0.13.3
   Compiling ref-cast-impl v1.0.22
   Compiling async-stream v0.3.5
   Compiling universal-hash v0.5.1
   Compiling auto_impl v1.2.0
   Compiling polyval v0.6.2
   Compiling dlopen2_derive v0.4.0
   Compiling yoke-derive v0.7.4
   Compiling deno_node v0.115.0 (/build/source/ext/node)
   Compiling crc-catalog v1.1.1
   Compiling hexf-parse v0.2.1
   Compiling simdutf8 v0.1.4
   Compiling ident_case v1.0.1
   Compiling signal-hook v0.3.17
   Compiling zstd-safe v6.0.6
   Compiling fallible-streaming-iterator v0.1.9
   Compiling strsim v0.11.1
   Compiling fallible-iterator v0.3.0
   Compiling deno_napi v0.109.0 (/build/source/ext/napi)
   Compiling crc v2.1.0
   Compiling ghash v0.5.1
   Compiling axum-core v0.4.5
   Compiling darling_core v0.20.10
   Compiling asn1-rs v0.5.2
   Compiling ctr v0.9.2
   Compiling aead v0.5.2
   Compiling opentelemetry v0.27.0
   Compiling phf_generator v0.10.0
   Compiling crossbeam-deque v0.8.5
   Compiling deno_unsync v0.4.1
   Compiling tokio-util v0.7.10
   Compiling tokio-stream v0.1.16
   Compiling crossbeam-channel v0.5.12
   Compiling http v0.2.12
   Compiling filetime v0.2.23
   Compiling outref v0.5.1
   Compiling vsimd v0.8.0
   Compiling relative-path v1.9.2
   Compiling unic-char-range v0.9.0
   Compiling raw-window-handle v0.6.1
   Compiling glow v0.13.1
   Compiling tower v0.4.13
   Compiling unic-common v0.9.0
   Compiling radix_fmt v1.0.0
   Compiling rustls-tokio-stream v0.3.0
   Compiling tokio-rustls v0.26.0
   Compiling matchit v0.7.3
   Compiling profiling v1.0.15
   Compiling base64-simd v0.8.0
   Compiling unic-ucd-version v0.9.0
   Compiling unic-char-property v0.9.0
   Compiling tokio-socks v0.5.1
   Compiling string_cache_codegen v0.5.2
   Compiling pkcs1 v0.7.5
   Compiling color-print-proc-macro v0.3.5
   Compiling indexmap v2.3.0
   Compiling bitflags v2.6.0
   Compiling url v2.4.1
   Compiling uuid v1.8.0
   Compiling debugid v0.8.0
   Compiling bincode v1.3.3
   Compiling triomphe v0.1.13
   Compiling hstr v0.2.9
   Compiling swc_allocator v0.1.8
   Compiling deno_path_util v0.2.1
   Compiling swc_atoms v0.6.7
   Compiling sourcemap v8.0.1
   Compiling sourcemap v9.0.0
   Compiling which v6.0.1
   Compiling which v4.4.2
   Compiling h2 v0.4.4
   Compiling serdect v0.2.0
   Compiling sec1 v0.7.3
   Compiling swc_common v0.37.5
   Compiling elliptic-curve v0.13.8
   Compiling petgraph v0.6.4
   Compiling hickory-proto v0.24.1
   Compiling deno_semver v0.5.16
   Compiling ecdsa v0.16.9
   Compiling deno_media_type v0.2.1
   Compiling arrayvec v0.7.4
   Compiling primeorder v0.13.6
   Compiling swc_cached v0.3.20
   Compiling flate2 v1.0.31
   Compiling chrono v0.4.37
   Compiling swc_config v0.1.15
   Compiling swc_ecma_ast v0.118.2
   Compiling gpu-descriptor-types v0.2.0
   Compiling spirv v0.3.0+sdk-1.3.268.0
   Compiling swc_fast_graph v0.25.0
   Compiling gpu-alloc-types v0.3.0
   Compiling text_lines v0.6.0
   Compiling swc_graph_analyzer v0.26.0
   Compiling gpu-alloc v0.6.0
   Compiling gpu-descriptor v0.3.0
   Compiling swc_ecma_loader v0.49.1
   Compiling hyper v1.4.1
   Compiling wgpu-types v0.20.0
   Compiling rusqlite v0.32.0
   Compiling napi_sym v0.108.0 (/build/source/ext/napi/sym)
   Compiling naga v0.20.0
   Compiling darling_macro v0.20.10
   Compiling hickory-resolver v0.24.1
   Compiling nix v0.27.1
   Compiling async-compression v0.4.11
   Compiling hyper-util v0.1.7
   Compiling tower-http v0.6.1
   Compiling hyper-rustls v0.27.2
   Compiling hyper-timeout v0.5.1
   Compiling ron v0.8.1
   Compiling v8 v130.0.1
   Compiling halfbrown v0.2.5
   Compiling deno_terminal v0.1.1
   Compiling phf_codegen v0.11.2
   Compiling float-cmp v0.9.0
   Compiling os_pipe v1.1.5
   Compiling fdeflate v0.3.4
   Compiling dyn-clone v1.0.17
   Compiling error_reporter v1.0.0
   Compiling same-file v1.0.6
   Compiling wtf8 v0.1.0
   Compiling ucd-trie v0.1.6
   Compiling mac v0.1.1
   Compiling v8_valueserializer v0.1.1
   Compiling futf v0.1.5
   Compiling pest v2.7.9
   Compiling fastwebsockets v0.8.0
   Compiling walkdir v2.3.2
   Compiling png v0.17.13
   Compiling value-trait v0.10.0
   Compiling markup5ever v0.12.1
   Compiling rsa v0.9.6
   Compiling deno_package_json v0.1.2
   Compiling hdrhistogram v7.5.4
   Compiling darling v0.20.10
   Compiling p256 v0.13.2
   Compiling tonic v0.12.3
   Compiling p384 v0.13.0
   Compiling opentelemetry_sdk v0.27.0
   Compiling der-parser v8.2.0
   Compiling h2 v0.3.26
   Compiling rayon v1.10.0
   Compiling faster-hex v0.9.0
   Compiling unic-ucd-ident v0.9.0
   Compiling http-body v0.4.6
   Compiling x25519-dalek v2.0.1
   Compiling zerofrom v0.1.4
   Compiling lazy-regex v3.1.0
   Compiling ed25519 v2.2.3
   Compiling swc_ecma_visit v0.104.8
   Compiling swc_ecma_parser v0.149.1
   Compiling swc_ecma_codegen v0.155.1
   Compiling anstyle-parse v0.2.3
   Compiling serde_v8 v0.230.0
   Compiling ordered-float v2.10.1
   Compiling inotify-sys v0.1.5
   Compiling memmap2 v0.5.10
   Compiling nibble_vec v0.1.0
   Compiling anstyle-query v1.0.2
   Compiling deno_core v0.321.0
   Compiling fiat-crypto v0.1.20
   Compiling color_quant v1.1.0
   Compiling anstyle v1.0.8
   Compiling base32 v0.5.1
   Compiling path-clean v0.1.0
   Compiling keccak v0.1.5
   Compiling colorchoice v1.0.0
   Compiling precomputed-hash v0.1.1
   Compiling is_terminal_polyfill v1.70.1
   Compiling endian-type v0.1.2
   Compiling bytemuck v1.15.0
   Compiling sha3 v0.10.8
   Compiling radix_trie v0.2.1
   Compiling anstream v0.6.15
   Compiling string_cache v0.8.7
   Compiling libffi v3.2.0
   Compiling image v0.24.9
   Compiling node_resolver v0.17.0 (/build/source/resolvers/node)
   Compiling dynasmrt v1.2.3
   Compiling serde-value v0.7.0
   Compiling inotify v0.9.6
   Compiling hyper v0.14.28
   Compiling opentelemetry-proto v0.27.0
   Compiling ed25519-dalek v2.1.1
   Compiling yoke v0.7.4
   Compiling swc_ecma_utils v0.134.2
   Compiling urlpattern v0.3.0
   Compiling x509-parser v0.15.1
   Compiling saffron v0.1.0
   Compiling tokio-eld v0.2.0
   Compiling derive_builder_core v0.20.0
   Compiling simd-json v0.14.0
   Compiling pest_meta v2.7.9
   Compiling denokv_sqlite v0.8.4
   Compiling tendril v0.4.3
   Compiling swc_ecma_transforms_base v0.145.0
   Compiling dprint-swc-ext v0.20.0
   Compiling dsa v0.6.3
   Compiling deno_permissions v0.38.0 (/build/source/runtime/permissions)
   Compiling deno_tls v0.165.0 (/build/source/ext/tls)
   Compiling deno_io v0.88.0 (/build/source/ext/io)
   Compiling ed448-goldilocks v0.8.3
   Compiling denokv_remote v0.8.4
   Compiling p521 v0.13.3
   Compiling p224 v0.13.2
   Compiling k256 v0.13.3
   Compiling swc_ecma_transforms_classes v0.134.0
   Compiling swc_ecma_transforms_react v0.191.0
   Compiling deno_net v0.170.0 (/build/source/ext/net)
   Compiling deno_web v0.209.0 (/build/source/ext/web)
   Compiling deno_fetch v0.202.0 (/build/source/ext/fetch)
   Compiling swc_ecma_transforms_typescript v0.198.1
   Compiling deno_fs v0.88.0 (/build/source/ext/fs)
   Compiling swc_ecma_transforms_proposal v0.179.0
   Compiling terminal_size v0.3.0
   Compiling fd-lock v4.0.2
   Compiling jsonc-parser v0.26.2
   Compiling import_map v0.20.1
   Compiling deno_websocket v0.183.0 (/build/source/ext/websocket)
   Compiling swc_ecma_transforms_optimization v0.208.0
   Compiling deno_webgpu v0.145.0 (/build/source/ext/webgpu)
   Compiling dprint-core v0.66.2
   Compiling deno_ast v0.43.3
   Compiling serde_bytes v0.11.14
   Compiling ipnetwork v0.20.0
   Compiling opentelemetry-http v0.27.0
   Compiling aes-gcm v0.10.3
   Compiling aead-gcm-stream v0.3.0
   Compiling dlopen2 v0.6.1
   Compiling aes-kw v0.2.1
   Compiling ecb v0.1.2
   Compiling ripemd v0.1.3
   Compiling sm3 v0.4.2
   Compiling md4 v0.10.2
   Compiling md-5 v0.10.6
   Compiling blake2 v0.10.6
   Compiling html5ever v0.27.0
   Compiling caseless v0.2.1
   Compiling webpki-root-certs v0.26.6
   Compiling idna v0.3.0
   Compiling deno_whoami v0.1.0
   Compiling errno v0.2.8
   Compiling vte_generate_state_changes v0.1.1
   Compiling bstr v1.9.1
   Compiling unicase v2.7.0
   Compiling itertools v0.10.5
   Compiling clap_lex v0.7.2
   Compiling fastrand v2.0.2
   Compiling memmem v0.1.1
   Compiling cache_control v0.2.0
   Compiling unicode-segmentation v1.11.0
   Compiling option-ext v0.2.0
   Compiling dirs-sys v0.4.1
   Compiling tempfile v3.10.1
   Compiling rustyline v13.0.0
   Compiling clap_builder v4.5.15
   Compiling globset v0.4.14
   Compiling deno_http v0.176.0 (/build/source/ext/http)
   Compiling vte v0.11.1
   Compiling deno_canvas v0.47.0 (/build/source/ext/canvas)
   Compiling deno_crypto v0.192.0 (/build/source/ext/crypto)
   Compiling deno_ffi v0.165.0 (/build/source/ext/ffi)
   Compiling opentelemetry-otlp v0.27.0
   Compiling deno_kv v0.86.0 (/build/source/ext/kv)
   Compiling deno_webstorage v0.173.0 (/build/source/ext/webstorage)
   Compiling deno_url v0.178.0 (/build/source/ext/url)
   Compiling deno_broadcast_channel v0.172.0 (/build/source/ext/broadcast_channel)
   Compiling deno_cache v0.110.0 (/build/source/ext/cache)
   Compiling deno_console v0.178.0 (/build/source/ext/console)
   Compiling deno_webidl v0.178.0 (/build/source/ext/webidl)
   Compiling deno_cron v0.58.0 (/build/source/ext/cron)
   Compiling derive_builder_macro v0.20.0
   Compiling pest_generator v2.7.9
   Compiling notify v6.1.1
   Compiling color-print v0.3.5
   Compiling tokio-metrics v0.3.1
   Compiling dprint-core-macros v0.1.0
   Compiling twox-hash v1.6.3
   Compiling tiny_pretty v0.2.0
   Compiling netif v0.1.6
   Compiling thread_local v1.1.8
   Compiling unicode_categories v0.1.1
   Compiling countme v3.0.1
   Compiling css_dataset v0.4.1
   Compiling text-size v1.1.0
   Compiling deunicode v1.4.3
   Compiling pulldown-cmark v0.11.2
   Compiling heck v0.5.0
   Compiling opentelemetry-semantic-conventions v0.27.0
   Compiling slug v0.1.5
   Compiling raffia_macro v0.1.1
   Compiling deno_runtime v0.187.0 (/build/source/runtime)
   Compiling rowan v0.15.15
   Compiling ignore v0.4.20
   Compiling pest_derive v2.7.9
   Compiling derive_builder v0.20.0
   Compiling clap v4.5.16
warning: unused variable: `metrics_enabled`
  --> runtime/tokio_util.rs:62:3
   |
62 |   metrics_enabled: bool,
   |   ^^^^^^^^^^^^^^^ help: if this is intentional, prefix it with an underscore: `_metrics_enabled`
   |
   = note: `#[warn(unused_variables)]` on by default

   Compiling dirs v5.0.1
   Compiling asynchronous-codec v0.7.0
   Compiling serde_repr v0.1.16
   Compiling fluent-uri v0.1.4
   Compiling crossbeam-queue v0.3.11
   Compiling glibc_version v0.1.2
   Compiling is-docker v0.2.0
   Compiling utf8-width v0.1.7
   Compiling debug-ignore v1.0.5
   Compiling winnow v0.6.15
   Compiling entities v1.0.1
   Compiling zip v2.1.6
   Compiling maplit v1.0.2
   Compiling convert_case v0.4.0
   Compiling handlebars v6.1.0
   Compiling ammonia v4.0.0
   Compiling comrak v0.29.0
   Compiling lsp-types v0.97.0
   Compiling editpe v0.1.0
   Compiling derive_more v0.99.17
   Compiling zstd v0.12.4
   Compiling is-wsl v0.4.0
   Compiling html-escape v0.2.13
   Compiling zeromq v0.4.1
   Compiling yaml_parser v0.2.1
   Compiling shellexpand v3.1.0
   Compiling clap_complete v4.5.24
   Compiling deno_config v0.39.2
   Compiling raffia v0.9.1
   Compiling deno_graph v0.85.0
   Compiling strip-ansi-escapes v0.2.0
   Compiling xattr v1.3.1
   Compiling deno_lockfile v0.23.1
   Compiling jupyter-serde v0.4.0
   Compiling deno-tower-lsp-macros v0.9.0
   Compiling is-terminal v0.4.12
   Compiling quick-xml v0.31.0
   Compiling path-dedot v3.1.1
   Compiling humantime v2.1.0
   Compiling runtimelib v0.19.0
   Compiling deno_npm v0.25.4
   Compiling deno_task_shell v0.18.1
   Compiling env_logger v0.10.0
   Compiling quick-junit v0.3.6
   Compiling deno_resolver v0.10.0 (/build/source/resolvers/deno)
   Compiling tar v0.4.40
   Compiling dprint-plugin-markdown v0.17.8
   Compiling markup_fmt v0.16.0
   Compiling deno_lint v0.68.0
   Compiling clap_complete_fig v4.5.2
   Compiling malva v0.11.0
   Compiling pretty_yaml v0.5.0
   Compiling dprint-plugin-typescript v0.93.2
   Compiling libsui v0.5.0
   Compiling open v5.1.2
   Compiling deno_sqlformat v0.3.2
   Compiling dprint-plugin-json v0.19.4
   Compiling console_static_text v0.8.1
   Compiling dprint-plugin-jupyter v0.1.5
   Compiling deno_cache_dir v0.13.2
   Compiling fancy-regex v0.10.0
   Compiling rustyline-derive v0.7.0
   Compiling deno_tower_lsp v0.1.0
   Compiling shell-escape v0.1.5
   Compiling dotenvy v0.15.7
   Compiling dissimilar v1.0.4
   Compiling deno_doc v0.160.0
warning: `deno_runtime` (lib) generated 1 warning
   Compiling deno v2.1.0 (/build/source/cli)
error: linking with `/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/cc` failed: exit status: 1
  |
  = note: LC_ALL="C" PATH="/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/bin:/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/bin:/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/bin:/nix/store/6sn3alxhxzwz4q3bbmkh5ywgjj0g8m2a-cargo-1.82.0/bin:/nix/store/mpw31fkabmzis3w26fr8ffa2c479fq8g-cargo-auditable-0.6.2/bin:/nix/store/4kb60dy0dg80ww8gh2av4by4vwn8l48k-cmake-3.30.5/bin:/nix/store/mn9b3xqx9qpi6kq8ffgz9p55xc93hhgb-protobuf-28.3/bin:/nix/store/w3lkvw4vfq7dsr2akjn5qabcaj0wxqrp-auditable-cargo-1.82.0/bin:/nix/store/6sn3alxhxzwz4q3bbmkh5ywgjj0g8m2a-cargo-1.82.0/bin:/nix/store/xjndavbjpgzkabvnrl8xl6h51pksymfy-rustc-wrapper-1.82.0/bin:/nix/store/xjlvb8x7z3f5rxxswa3c6ghay74a58jm-patchelf-0.15.0/bin:/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin:/nix/store/xzfmarrq8x8s4ivpya24rrndqsq2ndiz-gcc-13.3.0/bin:/nix/store/26dy2y29fhissya64ygahwpidpvs3bm3-glibc-2.40-36-bin/bin:/nix/store/k48bha2fjqzarg52picsdfwlqx75aqbb-coreutils-9.5/bin:/nix/store/9bacph866qhmr2zfib1h49jixq5hhd01-binutils-wrapper-2.43.1/bin:/nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin:/nix/store/k48bha2fjqzarg52picsdfwlqx75aqbb-coreutils-9.5/bin:/nix/store/lfhmpajzgfmgl8xrdvp2r9hdi2rf17wy-findutils-4.10.0/bin:/nix/store/xrpvl6c1pyq7zazqnb41kgshmkr85da1-diffutils-3.10/bin:/nix/store/gvivnz7rb2gz1vy7d9mdxgzj9didz7w2-gnused-4.9/bin:/nix/store/14aswfz6pm8zvyyy927xzmi8x4rnvlc8-gnugrep-3.11/bin:/nix/store/45jb5s18799g8day8zjixrvknj4chp6r-gawk-5.3.1/bin:/nix/store/sdljgkhcmlflr785i4jffg1rvm294i1k-gnutar-1.35/bin:/nix/store/pg1n8f8zlwh4q4bsbnm9gwhx7cbix1m6-gzip-1.13/bin:/nix/store/y59bxw99pbld247dznzv352cqdhlybqi-bzip2-1.0.8-bin/bin:/nix/store/a08385589ajv3ahmp81nml9bh5dsi55n-gnumake-4.4.1/bin:/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin:/nix/store/0knrdpnzi5s4igcvzw8yhkj8daq84a2v-patch-2.7.6/bin:/nix/store/g6rf9zyrz8hrgz4r7sd2hab3j1afxdkr-xz-5.6.3-bin/bin:/nix/store/83jpg0nha0gp1pggdvsk7zh6wn5lgm00-file-5.45/bin" VSLANG="1033" "/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/cc" "-m64" "/build/rustcPGTD9U/symbols.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.060eg4i7fhpl61w7ya3f06ify.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.0by0ceubs6e6mpndlnq5q6tyb.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.0g247ceoigq1oivrpxyh5uld1.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.0u5ykmnem10qnvhcuek1l8g04.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.0zwhusvn6u8fs55rwvtdttssk.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.11qxwgipdawp6vylcw42gga1j.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.17jsnfoyzwyuuvoqjtmiev8f8.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.194c7dcnvg939mhaacpo5ep5j.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.1deurnbfi1q0b28w7p1d4lod2.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.1fp0rj1i72yckt4xmb0kzs7l4.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.1huyjqai7j9lolrx1lb12vpma.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.1vo5win145q8bgntre58jth7k.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.1wq7jzil2077cppoen0va698c.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.2lvulh5e51eq3uvvj1oadixt1.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.2yblni0qlpc5wec5vqhmfys29.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.310ihjzivh4gw5alq1t4wib55.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.34abiu05todkg50tymk8kwhmd.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.39lso919n4j0zwpz0rqlm1yjn.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.3dsy6miyiaz9gp6ayha3lp8vu.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.3pdg3jf7dr96zmtp4fcmim4mq.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.3wn6rkpjt56cnmfqel5hibkit.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.45l2f3391urhlqc6q7s90hx0w.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.47yga26ontyhah2ijbzq4dg85.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.4jmtqyi1tb9h7ilztga1l37jj.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.4wu6h7174iskydgbqp4pfk86s.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.56ewrs13krwe6u5pfodj3m5u2.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.5kuaq48euukgdmsgcw29ysbbk.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.5lllc6lo1ioydmftgacgwibea.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.5oauhgs8ufyipi5fv0q8l19cs.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.5rsdffehsx2n4p5z7xgjye3hq.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.5vep63nq06yjcpexhle31xnqj.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.62fnw6krpswfxwah36zvwojff.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.66ztqtrjvboa4subw5hd1ndgd.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.6hn9xeiq409qgckynhct0gkax.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.6pgxb8tskjs9v68qqkyjjpw1b.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.7gfk09ocegiilvgko1bo8sn8t.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.7r7yq4mfd644njfkz920bxj1a.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.8firbodx2inb6mb7c7cxa7nhz.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.8qqsfst3tkm4rmio6yy9ymbex.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.8tlb09ysb935bypp5w7nmt6di.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.8v1u3qlzuozp90eilkhaolu4q.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.9exa6swhwsi1qk7fevl7u2fd3.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.9ramx8a696nqwudsxfu4hq3ud.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.9uqie12v5ivnrfwuqv25vq2fm.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.ac56ljgf36d81i4ucsoxo8yax.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.aj2llhoy9yy466py784bhzla3.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.alurq49gj0dqfpr4pkuok3h6o.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.asqlfa91a9jgpr7gdz6vh0voo.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.bhxgb0ir0v2f2qvbolurlgjct.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.blzoadrjq7uqdscuvx4oxfg8u.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.booyy0w4dmfxi1v2r58mrndem.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.bxjb4ohm3s6hjb0n3x6186ywe.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.c1iax6a5uwqctrey701mnoji9.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.c8vg4kwe4jfi2vk2neyypv1cf.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.cmvkrhcb44zm0ivft8zpcfla0.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.czejfxyludjztr85e1r7cey75.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.d0l5p15jhzx4npe7zuya9lpvv.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.d6082f9w2rmh4p36m17zq1kds.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.ddnecsxrnwtqehoc6b6gbpnl7.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.deuuqcyrqxk78kupihrh1pvvy.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.df4u769xnwxqv7xi0rsjrgwfz.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.dhdws1w9f3p7caj0ene9zhzod.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.ds320qevr9a3uc2saa2ybs66z.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.dwpoblicdg745wpis9c85hnot.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.e6ow3sn3fw3b4ch5drnzt4gfq.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.e7scwckv9q4k69swrn5iriora.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.eci1a9ju5tx0l1q9ex4u21fad.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.elwfy4ubl3rufp8dfeqb7msjx.rcgu.o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99.0bvwtmphl456easq6rksianrr.rcgu.o" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/target/release/deps/libzstd-c523cd00483c3535.rlib" "/build/source/target/release/deps/libzstd_safe-e75b0a0267fef42f.rlib" "/build/source/target/release/deps/libzstd_sys-43cb430f140cace9.rlib" "/build/source/target/release/deps/libdeno_runtime-7d41e2a527060f94.rlib" "/build/source/target/release/deps/libtwox_hash-d2e9112e1276a21b.rlib" "/build/source/target/release/deps/libsignal_hook-b2a5e86ec62c7a13.rlib" "/build/source/target/release/deps/libtempfile-c119a100942d6e06.rlib" "/build/source/target/release/deps/libfastrand-c49275ce24817a2a.rlib" "/build/source/target/release/deps/libnetif-e1ffe5853e082021.rlib" "/build/source/target/release/deps/libdeno_ast-ac1c395ab6635e9a.rlib" "/build/source/target/release/deps/libswc_ecma_transforms_typescript-c41b6498a2ca7ec2.rlib" "/build/source/target/release/deps/libswc_ecma_transforms_react-da98745953756417.rlib" "/build/source/target/release/deps/libswc_config-0b7e711117adb9a3.rlib" "/build/source/target/release/deps/libswc_cached-2c9a2197706b7da4.rlib" "/build/source/target/release/deps/libdashmap-1281462b079066e4.rlib" "/build/source/target/release/deps/libswc_ecma_transforms_proposal-c6ae0fe057468102.rlib" "/build/source/target/release/deps/libswc_ecma_transforms_classes-289455539e7c2303.rlib" "/build/source/target/release/deps/libswc_ecma_transforms_base-8c782a298f1c435c.rlib" "/build/source/target/release/deps/libswc_ecma_loader-fcf9f31927283342.rlib" "/build/source/target/release/deps/libswc_ecma_codegen-32ccbe5ae25b1164.rlib" "/build/source/target/release/deps/libswc_ecma_utils-dbf4336d39d5ecc2.rlib" "/build/source/target/release/deps/libryu_js-c28422462ab4a487.rlib" "/build/source/target/release/deps/libswc_ecma_visit-6e6ffe9403daf89c.rlib" "/build/source/target/release/deps/libdeno_media_type-3e476e7e4152a77d.rlib" "/build/source/target/release/deps/libdprint_swc_ext-7f772ef9ef068015.rlib" "/build/source/target/release/deps/libswc_ecma_parser-2270f147c02ef74d.rlib" "/build/source/target/release/deps/libstacker-2489241300c28928.rlib" "/build/source/target/release/deps/libpsm-1d9a0a00674b3339.rlib" "/build/source/target/release/deps/libtyped_arena-337e736674272d19.rlib" "/build/source/target/release/deps/libsmartstring-1e1b6d7d46778557.rlib" "/build/source/target/release/deps/libswc_ecma_ast-e35fbcc9e3ca805e.rlib" "/build/source/target/release/deps/libtext_lines-533f6e89739a01e3.rlib" "/build/source/target/release/deps/libswc_common-62555bba36598591.rlib" "/build/source/target/release/deps/libbetter_scoped_tls-a738f6c4a32c39c4.rlib" "/build/source/target/release/deps/libscoped_tls-e0ddc14eabf6e4ff.rlib" "/build/source/target/release/deps/libsourcemap-5badabd02b6364e7.rlib" "/build/source/target/release/deps/libswc_allocator-87966da21000df60.rlib" "/build/source/target/release/deps/libbumpalo-7df482cd5fe3e840.rlib" "/build/source/target/release/deps/libswc_atoms-c4935dd688069c16.rlib" "/build/source/target/release/deps/libhstr-c45c25a73fd47eed.rlib" "/build/source/target/release/deps/libtriomphe-a4d54ea2f76e817d.rlib" "/build/source/target/release/deps/libswc_visit-fddf3da3265bbf3c.rlib" "/build/source/target/release/deps/libdebug_unreachable-5f2683fc4b2faca2.rlib" "/build/source/target/release/deps/libdeno_terminal-6d700fcab6707a08.rlib" "/build/source/target/release/deps/libopentelemetry_semantic_conventions-f09961fd24c157f3.rlib" "/build/source/target/release/deps/libopentelemetry_otlp-b736f05ad5bc645a.rlib" "/build/source/target/release/deps/libopentelemetry_proto-98d5009901e86410.rlib" "/build/source/target/release/deps/libtonic-913d310c45312486.rlib" "/build/source/target/release/deps/libhyper_timeout-59dd678961729b79.rlib" "/build/source/target/release/deps/libaxum-4e7affad4e0ff015.rlib" "/build/source/target/release/deps/libmatchit-64544f413da37d26.rlib" "/build/source/target/release/deps/libaxum_core-82803e010f9d506a.rlib" "/build/source/target/release/deps/libsync_wrapper-6ffd6ccfeb369c3e.rlib" "/build/source/target/release/deps/libopentelemetry_sdk-e82dcea11d071c22.rlib" "/build/source/target/release/deps/libopentelemetry_http-d675f5343d3e77a4.rlib" "/build/source/target/release/deps/libopentelemetry-637b4f2f5aaa5f36.rlib" "/build/source/target/release/deps/libcolor_print-395d3f1b8f3e00a9.rlib" "/build/source/target/release/deps/libnotify-556d262d8d908f85.rlib" "/build/source/target/release/deps/libwalkdir-d8b0cefac33315c8.rlib" "/build/source/target/release/deps/libsame_file-cfc9a17e0950897f.rlib" "/build/source/target/release/deps/libinotify-f3a645bcba086d55.rlib" "/build/source/target/release/deps/libinotify_sys-cd24e0b21694f654.rlib" "/build/source/target/release/deps/librustyline-9b8edab8c43da0d9.rlib" "/build/source/target/release/deps/libutf8parse-e666c28144cd4742.rlib" "/build/source/target/release/deps/libfd_lock-d456788134c53726.rlib" "/build/source/target/release/deps/libunicode_segmentation-fbc92c246628d00c.rlib" "/build/source/target/release/deps/libradix_trie-84d6624808d6782f.rlib" "/build/source/target/release/deps/libnibble_vec-4a6f4ccae86b3db0.rlib" "/build/source/target/release/deps/libendian_type-000224d60698872a.rlib" "/build/source/target/release/deps/libdeno_webstorage-aededb3732d0f7db.rlib" "/build/source/target/release/deps/libdeno_webidl-4f1d269148d9eb57.rlib" "/build/source/target/release/deps/libdeno_webgpu-dcd45d869a57f24c.rlib" "/build/source/target/release/deps/libwgpu_core-e4e7b9375cdc907c.rlib" "/build/source/target/release/deps/libron-aa66f4dae508f404.rlib" "/build/source/target/release/deps/libwgpu_hal-b952afe115624507.rlib" "/build/source/target/release/deps/libgpu_descriptor-61e24728be2866bf.rlib" "/build/source/target/release/deps/libgpu_descriptor_types-3270e19770a0353d.rlib" "/build/source/target/release/deps/libkhronos_egl-32d42728a53a861d.rlib" "/build/source/target/release/deps/liblibloading-d2287dd18529927f.rlib" "/build/source/target/release/deps/libprofiling-133169423c88f31e.rlib" "/build/source/target/release/deps/libgpu_alloc-640f8cc94064d407.rlib" "/build/source/target/release/deps/libgpu_alloc_types-f2e56c63fca5458c.rlib" "/build/source/target/release/deps/libash-5b43b3c47c922d17.rlib" "/build/source/target/release/deps/libnaga-4a4e50a73bafa97d.rlib" "/build/source/target/release/deps/libhexf_parse-41de14222746a915.rlib" "/build/source/target/release/deps/libunicode_xid-dc71607909f3968a.rlib" "/build/source/target/release/deps/libcodespan_reporting-620ee4c3b17f5698.rlib" "/build/source/target/release/deps/libunicode_width-c46fbf3cf8cb1f42.rlib" "/build/source/target/release/deps/libspirv-c9d3ec7c5b8fef60.rlib" "/build/source/target/release/deps/libwgpu_types-6a5073d9724be53e.rlib" "/build/source/target/release/deps/libraw_window_handle-b29a0c51396029cb.rlib" "/build/source/target/release/deps/libglow-545b0a1f75fe71dc.rlib" "/build/source/target/release/deps/libarrayvec-9cf745651ca3d538.rlib" "/build/source/target/release/deps/libdeno_web-bad443f6c0057e41.rlib" "/build/source/target/release/deps/libbase64_simd-aac47f8ab77088f0.rlib" "/build/source/target/release/deps/liboutref-842cbb208f0c4735.rlib" "/build/source/target/release/deps/libvsimd-02721de581561fe4.rlib" "/build/source/target/release/deps/libdeno_url-1e2cd9c2c4eb9921.rlib" "/build/source/target/release/deps/liburlpattern-e64af5007e543196.rlib" "/build/source/target/release/deps/libunic_ucd_ident-772a019fdc924ed5.rlib" "/build/source/target/release/deps/libunic_ucd_version-5129f2baf0536627.rlib" "/build/source/target/release/deps/libunic_common-29c8600dd11e1868.rlib" "/build/source/target/release/deps/libunic_char_property-43a7c87febf49b26.rlib" "/build/source/target/release/deps/libunic_char_range-1045842539cf2a05.rlib" "/build/source/target/release/deps/libdeno_node-fc18a61bee6a5bfd.rlib" "/build/source/target/release/deps/libtokio_eld-91f1537f121fb362.rlib" "/build/source/target/release/deps/libhdrhistogram-f84a197bd1b37816.rlib" "/build/source/target/release/deps/libcrossbeam_channel-b1110436ccdb57de.rlib" "/build/source/target/release/deps/libsimd_json-56f4e4b2cace0d41.rlib" "/build/source/target/release/deps/libvalue_trait-e6479e7b7b8f230b.rlib" "/build/source/target/release/deps/libhalfbrown-1e5a2ce9c7237d18.rlib" "/build/source/target/release/deps/libfloat_cmp-a69813969c7ca80d.rlib" "/build/source/target/release/deps/libidna-208a1e5887a58f06.rlib" "/build/source/target/release/deps/libk256-0eec5bad4935da5b.rlib" "/build/source/target/release/deps/libripemd-89cba5e2f4928556.rlib" "/build/source/target/release/deps/libmd5-ddba2130d84f367d.rlib" "/build/source/target/release/deps/libmd4-b842bc8e44b07502.rlib" "/build/source/target/release/deps/libsm3-3e31d7dce07a64f5.rlib" "/build/source/target/release/deps/libblake2-28b64530ae9617ac.rlib" "/build/source/target/release/deps/libsha3-286d6825ae49547c.rlib" "/build/source/target/release/deps/libkeccak-65a399276a54d012.rlib" "/build/source/target/release/deps/libecb-65d8beff4f146a78.rlib" "/build/source/target/release/deps/libaead_gcm_stream-348447665ce6df17.rlib" "/build/source/target/release/deps/libwebpki_root_certs-7d8a07260cdada05.rlib" "/build/source/target/release/deps/liberrno-501d4eee7eeb573a.rlib" "/build/source/target/release/deps/libyoke-48e96b245889841a.rlib" "/build/source/target/release/deps/libzerofrom-6908b3f6ac382d6e.rlib" "/build/source/target/release/deps/libstable_deref_trait-ea654872dc8404ec.rlib" "/build/source/target/release/deps/libdsa-7ce2f22032ee4e22.rlib" "/build/source/target/release/deps/libx509_parser-f74b5a7f82e66e10.rlib" "/build/source/target/release/deps/liboid_registry-41905273bf737e8f.rlib" "/build/source/target/release/deps/libder_parser-c1928f8d50add822.rlib" "/build/source/target/release/deps/libasn1_rs-87f86f91ce541738.rlib" "/build/source/target/release/deps/librusticata_macros-1148ebeb025343e7.rlib" "/build/source/target/release/deps/libnom-5fb3d2a1fd42f274.rlib" "/build/source/target/release/deps/libtime-f83f17d9df24a8ac.rlib" "/build/source/target/release/deps/libtime_core-4b6161bd6e399c1f.rlib" "/build/source/target/release/deps/libnum_conv-1f8e39e5166f855f.rlib" "/build/source/target/release/deps/libderanged-6556fbfc551db635.rlib" "/build/source/target/release/deps/libpowerfmt-968f24714411fcca.rlib" "/build/source/target/release/deps/libed25519_dalek-92c90f1bf89f56ed.rlib" "/build/source/target/release/deps/libed25519-afd79efc3e9f0961.rlib" "/build/source/target/release/deps/libp224-b9c1f8f50f94f50e.rlib" "/build/source/target/release/deps/libipnetwork-4dab94cd4ba4e961.rlib" "/build/source/target/release/deps/libnode_resolver-292bc94973ebe274.rlib" "/build/source/target/release/deps/libpath_clean-e21cabda76b17ab9.rlib" "/build/source/target/release/deps/liblazy_regex-41eb9275ce78db24.rlib" "/build/source/target/release/deps/libregex-ed78e43c41be9877.rlib" "/build/source/target/release/deps/libregex_automata-bd1344280accda93.rlib" "/build/source/target/release/deps/libaho_corasick-f61fd78869a1d4b4.rlib" "/build/source/target/release/deps/libregex_syntax-5eabf6ae71f4cab3.rlib" "/build/source/target/release/deps/libdeno_package_json-ff3a42af3c657034.rlib" "/build/source/target/release/deps/libdeno_semver-30c5e88a09f53f4a.rlib" "/build/source/target/release/deps/libmonch-cc7f5ddbe68fa8fe.rlib" "/build/source/target/release/deps/libdeno_napi-16266972ceebc553.rlib" "/build/source/target/release/deps/liblibloading-1b7f34bba322f50e.rlib" "/build/source/target/release/deps/libdeno_kv-0cdd380ab498c4e6.rlib" "/build/source/target/release/deps/libfaster_hex-c7faba2731ac3496.rlib" "/build/source/target/release/deps/libdenokv_sqlite-3c9328449eb0873c.rlib" "/build/source/target/release/deps/libhex-fd9bc64e7532f6f9.rlib" "/build/source/target/release/deps/libtokio_stream-f1ffd16da6460610.rlib" "/build/source/target/release/deps/libv8_valueserializer-3599d0e04ae10a2a.rlib" "/build/source/target/release/deps/libencoding_rs-9381ced8415ceade.rlib" "/build/source/target/release/deps/libwtf8-f0947ced47f614c2.rlib" "/build/source/target/release/deps/libdenokv_remote-1655841947fb17a1.rlib" "/build/source/target/release/deps/libasync_stream-0ab2fad9dda09732.rlib" "/build/source/target/release/deps/libdenokv_proto-43ed17fb28cf1818.rlib" "/build/source/target/release/deps/libprost-cdeeb16c9bdc1608.rlib" "/build/source/target/release/deps/libdeno_http-457d86a31eb73695.rlib" "/build/source/target/release/deps/libmime-d754c0b07bad0490.rlib" "/build/source/target/release/deps/libmemmem-6d0a2cdac157cf06.rlib" "/build/source/target/release/deps/libitertools-428c5e92a3b7a78a.rlib" "/build/source/target/release/deps/libphf-109d70f535f39896.rlib" "/build/source/target/release/deps/libphf_shared-4d4b222bc1b901b2.rlib" "/build/source/target/release/deps/libsiphasher-a7e32b9dfa3a5d08.rlib" "/build/source/target/release/deps/libhyper-25d8e73e6ed4b5c1.rlib" "/build/source/target/release/deps/libh2-87408c4ebb753911.rlib" "/build/source/target/release/deps/libhttp_body-afd4c5d9f7cb3b9b.rlib" "/build/source/target/release/deps/libhttp-02c5dfde2c266362.rlib" "/build/source/target/release/deps/libdeno_websocket-70b0429c306b1d11.rlib" "/build/source/target/release/deps/libfastwebsockets-f38ebac7a0105859.rlib" "/build/source/target/release/deps/libsimdutf8-e609ac88204c49f0.rlib" "/build/source/target/release/deps/libutf8-88840c4e798a4036.rlib" "/build/source/target/release/deps/libdeno_net-f24311743e7546b9.rlib" "/build/source/target/release/deps/libcache_control-33014c36af82f876.rlib" "/build/source/target/release/deps/libdeno_fs-823cfc3b68c9345e.rlib" "/build/source/target/release/deps/libbase32-ade7beab27a7adb2.rlib" "/build/source/target/release/deps/librayon-6d4f59d8dd1951d6.rlib" "/build/source/target/release/deps/librayon_core-01675683656d9ec6.rlib" "/build/source/target/release/deps/libcrossbeam_deque-5545bb50ca84f7d6.rlib" "/build/source/target/release/deps/libcrossbeam_epoch-1e946772f05c343a.rlib" "/build/source/target/release/deps/libcrossbeam_utils-359330f605d38582.rlib" "/build/source/target/release/deps/libnix-3705d744606818a5.rlib" "/build/source/target/release/deps/libdeno_io-26ab78817dd092ae.rlib" "/build/source/target/release/deps/libfiletime-47d3f7a8ef7ba5b9.rlib" "/build/source/target/release/deps/libos_pipe-ae7daf2edcb3bdbc.rlib" "/build/source/target/release/deps/libfs3-7774fd3d4dca48c7.rlib" "/build/source/target/release/deps/libdeno_ffi-c425a4ce687743f3.rlib" "/build/source/target/release/deps/libdynasmrt-09c31f96cacee606.rlib" "/build/source/target/release/deps/libmemmap2-2781e75fa900b949.rlib" "/build/source/target/release/deps/libserde_value-4ad144542bacbea5.rlib" "/build/source/target/release/deps/libordered_float-383da0cdf59b92e6.rlib" "/build/source/target/release/deps/libdlopen2-829d1a6df2124c37.rlib" "/build/source/target/release/deps/liblibffi-98870f7d46ddf074.rlib" "/build/source/target/release/deps/liblibffi_sys-8d6009852a3974c4.rlib" "/build/source/target/release/deps/libdeno_fetch-456543df5ae86928.rlib" "/build/source/target/release/deps/liberror_reporter-a9adf08f90ff83a5.rlib" "/build/source/target/release/deps/libdyn_clone-9d9ac42ea1deddcc.rlib" "/build/source/target/release/deps/libdata_url-6ec18274346184c9.rlib" "/build/source/target/release/deps/libtower_http-958c071a3bfa9690.rlib" "/build/source/target/release/deps/libasync_compression-dd8935ad36b90e2c.rlib" "/build/source/target/release/deps/libbrotli-34c6f00dfa660c0f.rlib" "/build/source/target/release/deps/libbrotli_decompressor-2e2c96d336abdc0c.rlib" "/build/source/target/release/deps/liballoc_stdlib-e073ec2b7b3586d8.rlib" "/build/source/target/release/deps/liballoc_no_stdlib-c750780a48cd3439.rlib" "/build/source/target/release/deps/libdeno_permissions-428a7ba30255f1bb.rlib" "/build/source/target/release/deps/libwhich-5d0cb3868298f61d.rlib" "/build/source/target/release/deps/libhome-86dc3b91ef55f062.rlib" "/build/source/target/release/deps/librustix-0c3342cd1dcd076d.rlib" "/build/source/target/release/deps/liblinux_raw_sys-9681c298246218bc.rlib" "/build/source/target/release/deps/libfqdn-75c0d5b2b55bf9f3.rlib" "/build/source/target/release/deps/libdeno_terminal-117548d4e6a3a2a1.rlib" "/build/source/target/release/deps/libtermcolor-1610ca1760952845.rlib" "/build/source/target/release/deps/libdeno_path_util-0e5d3a76495d65c4.rlib" "/build/source/target/release/deps/libtokio_socks-2e5889400f496b0c.rlib" "/build/source/target/release/deps/libeither-798d64f1bde9fc75.rlib" "/build/source/target/release/deps/libhyper_rustls-9789ea9be4884e1c.rlib" "/build/source/target/release/deps/libtokio_rustls-5eb773ad6746549b.rlib" "/build/source/target/release/deps/libdeno_tls-14e50ed19f303cfd.rlib" "/build/source/target/release/deps/libwebpki_roots-d49ad2870da334d2.rlib" "/build/source/target/release/deps/librustls_tokio_stream-6fd67f7e0fa3018c.rlib" "/build/source/target/release/deps/librustls-8d799c3e09f4ff52.rlib" "/build/source/target/release/deps/libwebpki-788876b235104389.rlib" "/build/source/target/release/deps/libdeno_native_certs-88dee656c7d7f536.rlib" "/build/source/target/release/deps/librustls_native_certs-9281e6b7876a0554.rlib" "/build/source/target/release/deps/librustls_pemfile-59eeb585446a3f23.rlib" "/build/source/target/release/deps/libbase64-8ff56c9ac8e8cfb8.rlib" "/build/source/target/release/deps/libopenssl_probe-e90dda7a64097963.rlib" "/build/source/target/release/deps/librustls_pki_types-ef5cf17f76399592.rlib" "/build/source/target/release/deps/libhttp_body_util-cf0806e917aeaeaa.rlib" "/build/source/target/release/deps/libhyper_util-a51fbbc9c0e57c0d.rlib" "/build/source/target/release/deps/libtower-c8b097ad6a8edc8c.rlib" "/build/source/target/release/deps/libindexmap-95988cc5536b1107.rlib" "/build/source/target/release/deps/libhashbrown-fb1e10e8ea8fd60d.rlib" "/build/source/target/release/deps/libtower_layer-7976cd1884408489.rlib" "/build/source/target/release/deps/libtower_service-b63d227c970672fb.rlib" "/build/source/target/release/deps/libhyper-b92b64533aad8de7.rlib" "/build/source/target/release/deps/libwant-876571d106ac7f89.rlib" "/build/source/target/release/deps/libtry_lock-f746847ca2549466.rlib" "/build/source/target/release/deps/libhttparse-e9b278baa903fec7.rlib" "/build/source/target/release/deps/libh2-7769952abbc39572.rlib" "/build/source/target/release/deps/libtokio_util-cdb07728ba6d9dcf.rlib" "/build/source/target/release/deps/libhttpdate-ca098427ef4862c2.rlib" "/build/source/target/release/deps/libhttp_body-c955dc101d4eb4b2.rlib" "/build/source/target/release/deps/libhttp-63b0830f33ab4005.rlib" "/build/source/target/release/deps/libfnv-f8b791485393bf19.rlib" "/build/source/target/release/deps/libhickory_resolver-9b883d3620ad728c.rlib" "/build/source/target/release/deps/libresolv_conf-d2197332a7ad6e5b.rlib" "/build/source/target/release/deps/libhostname-51995ce99fc09c7e.rlib" "/build/source/target/release/deps/libmatch_cfg-8fcdbc71611f84c6.rlib" "/build/source/target/release/deps/libquick_error-c9804f3b1c39e99a.rlib" "/build/source/target/release/deps/liblru_cache-683cfea3f11b65be.rlib" "/build/source/target/release/deps/liblinked_hash_map-7045d50fa13e1337.rlib" "/build/source/target/release/deps/libhickory_proto-91414728ce100882.rlib" "/build/source/target/release/deps/libipnet-c624fc8aa71b411e.rlib" "/build/source/target/release/deps/libtracing-09201f14551e2e66.rlib" "/build/source/target/release/deps/libtracing_core-4a6292bcd1f632ad.rlib" "/build/source/target/release/deps/libdeno_crypto-d5462244e93c9648.rlib" "/build/source/target/release/deps/libx25519_dalek-33a6b324c9611511.rlib" "/build/source/target/release/deps/libp521-9ce35c153d9f3eaf.rlib" "/build/source/target/release/deps/libp384-5ce05e5138d69fee.rlib" "/build/source/target/release/deps/libserde_bytes-db00011c764fe403.rlib" "/build/source/target/release/deps/libed448_goldilocks-8a65dd7487ce95cf.rlib" "/build/source/target/release/deps/libfiat_crypto-767b379c9083e952.rlib" "/build/source/target/release/deps/libcurve25519_dalek-1cfcd38ac7173954.rlib" "/build/source/target/release/deps/libaes_gcm-d3ae06cc2263aade.rlib" "/build/source/target/release/deps/libctr-8e8026ce78bb7b74.rlib" "/build/source/target/release/deps/libghash-f6e58a1e9ce46596.rlib" "/build/source/target/release/deps/libpolyval-6d763d65c2ddbf54.rlib" "/build/source/target/release/deps/libopaque_debug-60a660a0c273efa4.rlib" "/build/source/target/release/deps/libuniversal_hash-a17fdd1728003948.rlib" "/build/source/target/release/deps/libaead-7dad3b52e07148f9.rlib" "/build/source/target/release/deps/libsha1-f2898b41972fbd15.rlib" "/build/source/target/release/deps/librsa-fda10f5f4cd2cebb.rlib" "/build/source/target/release/deps/libpkcs1-d9d7f2430f6f4f79.rlib" "/build/source/target/release/deps/libnum_bigint_dig-10169bc8cc1595f6.rlib" "/build/source/target/release/deps/libnum_iter-d50f1b86c3217787.rlib" "/build/source/target/release/deps/liblazy_static-89ba1a5a87b96845.rlib" "/build/source/target/release/deps/libring-90479d88bbf3b3d6.rlib" "/build/source/target/release/deps/libspin-3f8835466a52bc36.rlib" "/build/source/target/release/deps/libuntrusted-7eec99dbe5d1d528.rlib" "/build/source/target/release/deps/libp256-d0e8301bc6e73d4b.rlib" "/build/source/target/release/deps/libecdsa-97c00ba009e4be52.rlib" "/build/source/target/release/deps/librfc6979-94d3a35806b06150.rlib" "/build/source/target/release/deps/libsignature-7b98e4c2b4a7cce6.rlib" "/build/source/target/release/deps/libprimeorder-a9c8e46a2ed7ca0d.rlib" "/build/source/target/release/deps/libelliptic_curve-6ca59fc60aac7fbb.rlib" "/build/source/target/release/deps/libsec1-44921884760c7293.rlib" "/build/source/target/release/deps/libpkcs8-860640edc8c5a49a.rlib" "/build/source/target/release/deps/libpkcs5-a475d508c130d4ca.rlib" "/build/source/target/release/deps/libspki-844b745d7eca2a65.rlib" "/build/source/target/release/deps/libscrypt-ef30b16a9716950d.rlib" "/build/source/target/release/deps/libsalsa20-00833615f2c73def.rlib" "/build/source/target/release/deps/libpassword_hash-00258205c97a7f99.rlib" "/build/source/target/release/deps/libpbkdf2-96b5a18493228b1c.rlib" "/build/source/target/release/deps/libcbc-913e46384053361a.rlib" "/build/source/target/release/deps/libder-e91adb6a0a2bba5f.rlib" "/build/source/target/release/deps/libpem_rfc7468-c3a74b9f4da2ed32.rlib" "/build/source/target/release/deps/libbase64ct-dbd6e5d08fa94a73.rlib" "/build/source/target/release/deps/libhkdf-f37ce1ef68f57520.rlib" "/build/source/target/release/deps/libhmac-316adacdea4adb2a.rlib" "/build/source/target/release/deps/libcrypto_bigint-cea9cd490eb0a518.rlib" "/build/source/target/release/deps/libserdect-a0f7414de5a60919.rlib" "/build/source/target/release/deps/libbase16ct-9a36d7144473d9c2.rlib" "/build/source/target/release/deps/libgroup-baa706fc1aad44f6.rlib" "/build/source/target/release/deps/libff-aae14374e76e659a.rlib" "/build/source/target/release/deps/libbase64-04cf88b46cf435fe.rlib" "/build/source/target/release/deps/libaes_kw-2f7ab099c3de3a7a.rlib" "/build/source/target/release/deps/libaes-8c4b4a1ffe5ac9bf.rlib" "/build/source/target/release/deps/libcipher-97d6e06837422062.rlib" "/build/source/target/release/deps/libinout-20e0ec53b059cbde.rlib" "/build/source/target/release/deps/libblock_padding-52254a8170d4ee3d.rlib" "/build/source/target/release/deps/libdeno_cron-e6dfe9d61e2d71fc.rlib" "/build/source/target/release/deps/libsaffron-b8c3b1bf875ff02d.rlib" "/build/source/target/release/deps/libnom-5faaa73ba8b70872.rlib" "/build/source/target/release/deps/libchrono-4d902f6255a2142e.rlib" "/build/source/target/release/deps/libdeno_console-7492fe3b1f9c7ed7.rlib" "/build/source/target/release/deps/libdeno_canvas-3cea2c00b6e8a262.rlib" "/build/source/target/release/deps/libimage-edd982feb9e94485.rlib" "/build/source/target/release/deps/libbytemuck-6a4243c4ecf4ef02.rlib" "/build/source/target/release/deps/libcolor_quant-7a682f8f774d6587.rlib" "/build/source/target/release/deps/libbyteorder-77aa14bf219b1c23.rlib" "/build/source/target/release/deps/libpng-4dc37b58d89354ae.rlib" "/build/source/target/release/deps/libflate2-f62ce3ce8e8c0fb6.rlib" "/build/source/target/release/deps/liblibz_sys-c42fb517299f5651.rlib" "/build/source/target/release/deps/libfdeflate-107c3f6d3bfea026.rlib" "/build/source/target/release/deps/libsimd_adler32-8e5cb5f5d0817765.rlib" "/build/source/target/release/deps/libcrc32fast-61c160eb0f8abdfa.rlib" "/build/source/target/release/deps/libbitflags-ee732f5bdfef7a1a.rlib" "/build/source/target/release/deps/libdeno_cache-03f6ed2be0042898.rlib" "/build/source/target/release/deps/libsha2-c5305f068f6f00d6.rlib" "/build/source/target/release/deps/libcpufeatures-c8958c8bb32d19fa.rlib" "/build/source/target/release/deps/libdigest-947235ebcfffcaaf.rlib" "/build/source/target/release/deps/libsubtle-82d1f23c3d34fea6.rlib" "/build/source/target/release/deps/libconst_oid-653785cb6458b542.rlib" "/build/source/target/release/deps/libblock_buffer-67c8ace647ca702d.rlib" "/build/source/target/release/deps/libcrypto_common-b50f8eaa57b1a74e.rlib" "/build/source/target/release/deps/libgeneric_array-51cc41ffa8c7b79e.rlib" "/build/source/target/release/deps/libtypenum-300911a9d23da9b7.rlib" "/build/source/target/release/deps/libzeroize-c893919ad5d616ef.rlib" "/build/source/target/release/deps/librusqlite-9d9342f44985fd5a.rlib" "/build/source/target/release/deps/libfallible_streaming_iterator-9e1dc9fe6fd68f96.rlib" "/build/source/target/release/deps/libfallible_iterator-19fcc1724eb6ffb3.rlib" "/build/source/target/release/deps/libhashlink-0f80502ce73be689.rlib" "/build/source/target/release/deps/liblibsqlite3_sys-6b4c2c4eb791c71d.rlib" "/build/source/target/release/deps/libdeno_broadcast_channel-41f9c58ea1ad6edf.rlib" "/build/source/target/release/deps/libdeno_core-b9540beb3e527e8e.rlib" "/build/source/target/release/deps/libbincode-9f4edb49c1421c39.rlib" "/build/source/target/release/deps/libdeno_core_icudata-2b3d0fa13f04e9b0.rlib" "/build/source/target/release/deps/libmemoffset-81a7b1c609c9af80.rlib" "/build/source/target/release/deps/libstatic_assertions-0129af35467dcc83.rlib" "/build/source/target/release/deps/libcooked_waker-11c950c36eeb91e4.rlib" "/build/source/target/release/deps/libsourcemap-dad4ca75b771d739.rlib" "/build/source/target/release/deps/libbase64_simd-b2955ca5689162c7.rlib" "/build/source/target/release/deps/libsimd_abstraction-185b917035add3c3.rlib" "/build/source/target/release/deps/liboutref-020e865a2525aeab.rlib" "/build/source/target/release/deps/libunicode_id_start-fea3fe0220adc8db.rlib" "/build/source/target/release/deps/libdata_encoding-1e5a3958ce11014b.rlib" "/build/source/target/release/deps/libif_chain-befb8e48b1d4baec.rlib" "/build/source/target/release/deps/libserde_json-6c5ab0f47d27b616.rlib" "/build/source/target/release/deps/libitoa-418b959b338e35b8.rlib" "/build/source/target/release/deps/libryu-9ce43b795a0e540f.rlib" "/build/source/target/release/deps/libbitvec-8bf898c95a87e85e.rlib" "/build/source/target/release/deps/libwyz-87842f344cb23576.rlib" "/build/source/target/release/deps/libtap-48308a7e327aca2d.rlib" "/build/source/target/release/deps/libradium-55239c56578414aa.rlib" "/build/source/target/release/deps/libfunty-decd2c646fc5ab68.rlib" "/build/source/target/release/deps/librustc_hash-ef623f314b3143e5.rlib" "/build/source/target/release/deps/libdebugid-7f3c0ebb5990d417.rlib" "/build/source/target/release/deps/libuuid-63dfaf45117e6dd5.rlib" "/build/source/target/release/deps/libdeno_unsync-86aed38e32ff6e8b.rlib" "/build/source/target/release/deps/libtokio-0105b4a3d6b24150.rlib" "/build/source/target/release/deps/libsignal_hook_registry-0dcf4a8b2d833274.rlib" "/build/source/target/release/deps/libnum_cpus-a467fffe302b99a0.rlib" "/build/source/target/release/deps/libsocket2-4a2fc35e788ac983.rlib" "/build/source/target/release/deps/libmio-736df34a434cd659.rlib" "/build/source/target/release/deps/liblog-f06042b539658c24.rlib" "/build/source/target/release/deps/libwasm_dep_analyzer-a790a3e02728a4d5.rlib" "/build/source/target/release/deps/libindexmap-089293a668983633.rlib" "/build/source/target/release/deps/libequivalent-892afe702c2f3c3d.rlib" "/build/source/target/release/deps/libhashbrown-b7d61ac8e34eca49.rlib" "/build/source/target/release/deps/libahash-60cc4eafb826a580.rlib" "/build/source/target/release/deps/libzerocopy-1376c4801cd35665.rlib" "/build/source/target/release/deps/liballocator_api2-6362d3ab94cf9573.rlib" "/build/source/target/release/deps/libserde_v8-36c2d33fa2347ab8.rlib" "/build/source/target/release/deps/libthiserror-3a532090b357d978.rlib" "/build/source/target/release/deps/libnum_bigint-0561217400600046.rlib" "/build/source/target/release/deps/librand-09dfd82cb73d8499.rlib" "/build/source/target/release/deps/librand_chacha-79e34326d8d82822.rlib" "/build/source/target/release/deps/libppv_lite86-ad7210e2f4110307.rlib" "/build/source/target/release/deps/librand_core-9ce451b0db3bd5df.rlib" "/build/source/target/release/deps/libgetrandom-7aa25a2e59d62c31.rlib" "/build/source/target/release/deps/libnum_integer-ebf60390e03204aa.rlib" "/build/source/target/release/deps/libnum_traits-1d25b49d73bf23b2.rlib" "/build/source/target/release/deps/libbytes-b0203c62574046b3.rlib" "/build/source/target/release/deps/liburl-fb5a827ad0b21355.rlib" "/build/source/target/release/deps/libidna-a87316c17ff2ec6e.rlib" "/build/source/target/release/deps/libunicode_normalization-220bd7d24944be76.rlib" "/build/source/target/release/deps/libtinyvec-6fd259a3484c6f45.rlib" "/build/source/target/release/deps/libtinyvec_macros-5d2ac22a1dfe2533.rlib" "/build/source/target/release/deps/libunicode_bidi-a29e3cba9a240205.rlib" "/build/source/target/release/deps/libform_urlencoded-c2a1de6992f19a8a.rlib" "/build/source/target/release/deps/libpercent_encoding-d01a428828927b42.rlib" "/build/source/target/release/deps/libanyhow-67cb3c5ec05d16af.rlib" "/build/source/target/release/deps/libv8-069780e0ff0295a4.rlib" "/build/source/target/release/deps/libonce_cell-24a2e5ceaee7f358.rlib" "/build/source/target/release/deps/libbitflags-821ab69ef613a8a2.rlib" "/build/source/target/release/deps/libserde-80064e5d268e5b90.rlib" "/build/source/target/release/deps/libpin_project-68e9ef41d242ac37.rlib" "/build/source/target/release/deps/libfutures-9350124781a36c7e.rlib" "/build/source/target/release/deps/libfutures_executor-1dd1f2d35e4373aa.rlib" "/build/source/target/release/deps/libfutures_util-5112802e77a7182d.rlib" "/build/source/target/release/deps/libmemchr-fe9d5ae04cd3275d.rlib" "/build/source/target/release/deps/libfutures_io-1de81c27721ff0be.rlib" "/build/source/target/release/deps/libslab-02ffb629991bcd2d.rlib" "/build/source/target/release/deps/libfutures_channel-53782bdacfba89df.rlib" "/build/source/target/release/deps/libpin_project_lite-69488363b197f3c2.rlib" "/build/source/target/release/deps/libfutures_sink-3205b89d3d928c22.rlib" "/build/source/target/release/deps/libfutures_task-8be5c3de4c0c24d8.rlib" "/build/source/target/release/deps/libpin_utils-38e489a2b7bca6ea.rlib" "/build/source/target/release/deps/libfutures_core-9af032080ae48949.rlib" "/build/source/target/release/deps/libparking_lot-9c4fe60bf4ebe5bd.rlib" "/build/source/target/release/deps/libparking_lot_core-30a379c1f793547b.rlib" "/build/source/target/release/deps/liblibc-e344e7726191cacc.rlib" "/build/source/target/release/deps/libcfg_if-fc40cfd685dde3f7.rlib" "/build/source/target/release/deps/libsmallvec-c88f0bc6f7902663.rlib" "/build/source/target/release/deps/liblock_api-24400b71e076d263.rlib" "/build/source/target/release/deps/libscopeguard-b27d42234b7ee953.rlib" "/build/source/target/release/deps/libbit_set-d8db899d6a378c40.rlib" "/build/source/target/release/deps/libbit_vec-5145dc15f0724c89.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libstd-9b117ab0feb57856.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libpanic_unwind-c2de1d84386e2dd9.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libobject-7be4418ca8391795.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libmemchr-68abea09ab2c1897.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libaddr2line-284e2d20513f6235.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libgimli-6f6574450ed63804.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_demangle-1046617cf3f6c8f5.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libstd_detect-650f497c67c3f2f0.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libhashbrown-553d146dfcf632d9.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_std_workspace_alloc-0da1cc0236e1e504.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libminiz_oxide-443093efe50af2da.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libadler-e2b365b0adac93c2.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libunwind-4b65ac2387ccee77.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcfg_if-6a67218af2b9eb0c.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/liblibc-6767247362a636d7.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/liballoc-7fba7e9bdac08c4a.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_std_workspace_core-869902eeeb9830a7.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcore-d3ba7ebed6c55a98.rlib" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcompiler_builtins-401ed8e9abc36f20.rlib" "-Wl,-Bdynamic" "-ldl" "-ldl" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/target/release/gn_out/obj" "-L" "/build/source/target/release/build/psm-a2f95c7d3f34a215/out" "-L" "/build/source/target/release/build/libsqlite3-sys-0cb4a4ecc2cbc653/out" "-L" "/build/source/target/release/build/libz-sys-2af6f20f3dbbf279/out/lib" "-L" "/build/source/target/release/build/libz-sys-2af6f20f3dbbf279/out/lib64" "-L" "/build/source/target/release/build/ring-83744b956b58921d/out" "-L" "/build/source/target/release/build/libffi-sys-c0c58e16c77ac4d9/out/libffi-root/lib" "-L" "/build/source/target/release/build/libffi-sys-c0c58e16c77ac4d9/out/libffi-root/lib64" "-L" "/build/source/target/release/build/zstd-sys-5a6821942b1f081c/out" "-L" "/nix/store/2dns4qfj3lfmzfpg6qqpjjms0bsn9ain-rustc-1.82.0/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build-eec2f983790b8f99" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "/build/source/target/release/build/deno-eec2f983790b8f99/build_script_build_audit_data.o" "-Wl,--undefined=AUDITABLE_VERSION_INFO"
  = note: /nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: /build/source/target/release/deps/libdeno_core-b9540beb3e527e8e.rlib(deno_core-b9540beb3e527e8e.deno_core.9f9dfb2a0fc9e7bb-cgu.15.rcgu.o): in function `std::sync::once::Once::call_once::{{closure}}':
          deno_core.9f9dfb2a0fc9e7bb-cgu.15:(.text._ZN3std4sync4once4Once9call_once28_$u7b$$u7b$closure$u7d$$u7d$17h8ecf923a3773b25dE.llvm.11360551522530930841+0x73): undefined reference to `udata_setCommonData_74'
          /nix/store/va7kw1i822h95im4jacci19v0cqajfyf-binutils-2.43.1/bin/ld: /build/source/target/release/deps/libv8-069780e0ff0295a4.rlib(v8-069780e0ff0295a4.v8.3d778e712ab0ceba-cgu.13.rcgu.o): in function `v8::value_deserializer::ValueDeserializerHelper::transfer_shared_array_buffer':
          v8.3d778e712ab0ceba-cgu.13:(.text._ZN2v818value_deserializer23ValueDeserializerHelper28transfer_shared_array_buffer17hed757b5c05375279E+0x2): undefined reference to `v8__ValueDeserializer__TransferSharedArrayBuffer'
          collect2: error: ld returned 1 exit status
          
  = note: some `extern` functions couldn't be found; some native libraries may need to be installed or have their path specified
  = note: use the `-l` flag to specify native libraries to link
  = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#rustc-link-lib)

error: could not compile `deno` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
```
