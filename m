From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matugen: init at 2.2.0
Date: Wed, 08 May 2024 12:53:53 +0000
Message-ID: <309592.c2100513435@nixpkgs.nixlore.dev>
In-Reply-To: <309592@nixpkgs.nixlore.dev>
References: <309592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309592#issuecomment-2100513435
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Indicates a build log.

Build log (aarch64-darwin)
```
❯ nix-build -A matugen
this derivation will be built:
  /nix/store/wy3v1qsnjzdc39zxb334z9v4l6rgw763-matugen-2.2.0.drv
building '/nix/store/wy3v1qsnjzdc39zxb334z9v4l6rgw763-matugen-2.2.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/hbs01wkhy550ga0mi2vanx3gsz6fgcg2-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/1dhhhzc0lnazkii59zfqr6ynwlakmir0-matugen-2.2.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-matugen-2.2.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-matugen-2.2.0.drv-0/matugen-2.2.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_AARCH64_APPLE_DARWIN=/nix/store/qw1k8cijsmff5pjb7bmj27v5m9k2hzl0-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/qw1k8cijsmff5pjb7bmj27v5m9k2hzl0-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/qw1k8cijsmff5pjb7bmj27v5m9k2hzl0-clang-wrapper-16.0.6/bin/cc CC_AARCH64_APPLE_DARWIN=/nix/store/qw1k8cijsmff5pjb7bmj27v5m9k2hzl0-clang-wrapper-16.0.6/bin/cc CXX_AARCH64_APPLE_DARWIN=/nix/store/qw1k8cijsmff5pjb7bmj27v5m9k2hzl0-clang-wrapper-16.0.6/bin/c++ CARGO_TARGET_AARCH64_APPLE_DARWIN_LINKER=/nix/store/qw1k8cijsmff5pjb7bmj27v5m9k2hzl0-clang-wrapper-16.0.6/bin/cc CARGO_BUILD_TARGET=aarch64-apple-darwin HOST_CC=/nix/store/qw1k8cijsmff5pjb7bmj27v5m9k2hzl0-clang-wrapper-16.0.6/bin/cc HOST_CXX=/nix/store/qw1k8cijsmff5pjb7bmj27v5m9k2hzl0-clang-wrapper-16.0.6/bin/c++ cargo build -j 10 --target aarch64-apple-darwin --frozen --profile release
   Compiling libc v0.2.151
   Compiling autocfg v1.1.0
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.71
   Compiling unicode-ident v1.0.12
   Compiling memchr v2.6.4
   Compiling serde v1.0.193
   Compiling scopeguard v1.2.0
   Compiling once_cell v1.19.0
   Compiling simd-adler32 v0.3.7
   Compiling itoa v1.0.10
   Compiling crossbeam-utils v0.8.18
   Compiling pin-project-lite v0.2.13
   Compiling adler v1.0.2
   Compiling bytes v1.5.0
   Compiling lock_api v0.4.11
   Compiling miniz_oxide v0.7.1
   Compiling log v0.4.20
   Compiling untrusted v0.9.0
   Compiling crc32fast v1.3.2
   Compiling hashbrown v0.14.3
   Compiling quote v1.0.33
   Compiling equivalent v1.0.1
   Compiling slab v0.4.9
   Compiling syn v2.0.43
   Compiling cc v1.0.83
   Compiling futures-core v0.3.30
   Compiling spin v0.9.8
   Compiling crossbeam-epoch v0.9.17
   Compiling indexmap v2.2.2
   Compiling rayon-core v1.12.0
   Compiling tinyvec_macros v0.1.1
   Compiling ryu v1.0.16
   Compiling rustls v0.21.10
   Compiling getrandom v0.2.11
   Compiling num_cpus v1.16.0
   Compiling mio v0.8.10
   Compiling socket2 v0.5.5
   Compiling crossbeam-deque v0.8.4
   Compiling tinyvec v1.6.0
   Compiling tracing-core v0.1.32
   Compiling fnv v1.0.7
   Compiling percent-encoding v2.3.1
   Compiling rustix v0.38.28
   Compiling ring v0.17.7
   Compiling tokio v1.35.1
   Compiling tracing v0.1.40
   Compiling form_urlencoded v1.2.1
   Compiling http v0.2.11
   Compiling flate2 v1.0.28
   Compiling unicode-normalization v0.1.22
   Compiling errno v0.3.8
   Compiling num-traits v0.2.17
   Compiling futures-task v0.3.30
   Compiling futures-sink v0.3.30
   Compiling futures-io v0.3.30
   Compiling bitflags v2.4.1
   Compiling pin-utils v0.1.0
   Compiling unicode-bidi v0.3.14
   Compiling httparse v1.8.0
   Compiling futures-util v0.3.30
   Compiling idna v0.5.0
   Compiling aho-corasick v1.1.2
   Compiling num-integer v0.1.45
   Compiling serde_derive v1.0.193
   Compiling system-configuration-sys v0.5.0
   Compiling utf8parse v0.2.1
   Compiling version_check v0.9.4
   Compiling either v1.9.0
   Compiling base64 v0.21.5
   Compiling serde_json v1.0.108
   Compiling bitflags v1.3.2
   Compiling core-foundation-sys v0.8.6
   Compiling regex-syntax v0.8.2
   Compiling tokio-util v0.7.10
   Compiling try-lock v0.2.5
   Compiling want v0.3.1
   Compiling ahash v0.8.7
   Compiling rayon v1.8.0
   Compiling h2 v0.3.22
   Compiling anstyle-parse v0.2.3
   Compiling url v2.5.0
   Compiling regex-automata v0.4.3
   Compiling is-terminal v0.4.9
   Compiling http-body v0.4.6
   Compiling backtrace v0.3.69
   Compiling dirs-sys-next v0.1.2
   Compiling futures-channel v0.3.30
   Compiling num-rational v0.4.1
   Compiling tower-service v0.3.2
   Compiling weezl v0.1.7
   Compiling semver v1.0.20
   Compiling gimli v0.28.1
   Compiling httpdate v1.0.3
   Compiling webpki-roots v0.25.3
   Compiling eyre v0.6.11
   Compiling option-ext v0.2.0
   Compiling thiserror v1.0.51
   Compiling rustls-webpki v0.101.7
   Compiling sct v0.7.1
   Compiling colorchoice v1.0.0
   Compiling anstyle-query v1.0.2
   Compiling anstyle v1.0.4
   Compiling anstream v0.6.5
   Compiling serde_spanned v0.6.5
   Compiling toml_datetime v0.6.5
   Compiling addr2line v0.21.0
   Compiling dirs-sys v0.4.1
   Compiling hyper v0.14.28
   Compiling regex v1.10.2
   Compiling tokio-rustls v0.24.1
   Compiling dirs-next v2.0.0
   Compiling jpeg-decoder v0.3.0
   Compiling core-foundation v0.9.4
   Compiling thiserror-impl v1.0.51
   Compiling dirs-sys v0.3.7
   Compiling flume v0.11.0
   Compiling object v0.32.2
   Compiling csv-core v0.1.11
   Compiling fdeflate v0.3.1
   Compiling zune-inflate v0.2.54
   Compiling rustc-demangle v0.1.23
   Compiling termcolor v1.4.0
   Compiling unicode-width v0.1.11
   Compiling heck v0.4.1
   Compiling bytemuck v1.14.0
   Compiling half v2.2.1
   Compiling humantime v2.1.0
   Compiling lebe v0.5.2
   Compiling zerocopy v0.7.32
   Compiling winnow v0.5.30
   Compiling bit_field v0.10.2
   Compiling clap_lex v0.6.0
   Compiling strsim v0.10.0
   Compiling smallvec v1.11.2
   Compiling indenter v0.3.3
   Compiling color_quant v1.1.0
   Compiling exr v1.71.0
   Compiling gif v0.12.0
   Compiling clap_builder v4.4.11
   Compiling toml_edit v0.21.0
   Compiling env_logger v0.10.1
   Compiling qoi v0.4.1
   Compiling clap_derive v4.4.7
   Compiling png v0.17.10
   Compiling hyper-rustls v0.24.2
   Compiling csv v1.3.0
   Compiling dirs v4.0.0
   Compiling system-configuration v0.5.1
   Compiling tiff v0.9.0
   Compiling term v0.7.0
   Compiling ureq v2.9.1
   Compiling directories v5.0.1
   Compiling serde_urlencoded v0.7.1
   Compiling rustls-pemfile v1.0.4
   Compiling encoding_rs v0.8.33
   Compiling lazy_static v1.4.0
   Compiling byteorder v1.5.0
   Compiling encode_unicode v1.0.0
   Compiling owo-colors v3.5.0
   Compiling paris v1.5.15
   Compiling mime v0.3.17
   Compiling ipnet v2.9.0
   Compiling color-eyre v0.6.2
   Compiling paris-log v1.0.2
   Compiling upon v0.8.0
   Compiling prettytable-rs v0.10.0
   Compiling reqwest v0.11.23
   Compiling image v0.24.7
   Compiling update-informer v1.1.0
   Compiling clap v4.4.11
   Compiling resolve-path v0.1.0
   Compiling toml v0.8.8
   Compiling enquote v1.1.0
   Compiling pretty_env_logger v0.5.0
   Compiling material-colors v0.1.6
   Compiling colorsys v0.6.7
   Compiling owo-colors v4.0.0
   Compiling matugen v2.2.0 (/private/tmp/nix-build-matugen-2.2.0.drv-0/source)
    Finished release [optimized] target(s) in 32.55s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 33 seconds
Running phase: checkPhase
Executing cargoCheckHook
++ cargo test -j 10 --profile release --target aarch64-apple-darwin --frozen -- --test-threads=10
   Compiling ring v0.17.7
   Compiling rustls v0.21.10
   Compiling sct v0.7.1
   Compiling rustls-webpki v0.101.7
   Compiling tokio-rustls v0.24.1
   Compiling ureq v2.9.1
   Compiling hyper-rustls v0.24.2
   Compiling reqwest v0.11.23
   Compiling update-informer v1.1.0
   Compiling matugen v2.2.0 (/private/tmp/nix-build-matugen-2.2.0.drv-0/source)
    Finished release [optimized] target(s) in 9.50s
     Running unittests src/main.rs (target/aarch64-apple-darwin/release/deps/matugen-470537f8fb43dbd0)

running 0 tests

test result: ok(B. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-matugen-2.2.0.drv-0/ in /nix/store/qb7p0c6jpp70fs9803gxqpiq3ixf4ni0-matugen-2.2.0...
patching script interpreter paths in /nix/store/qb7p0c6jpp70fs9803gxqpiq3ixf4ni0-matugen-2.2.0
stripping (with command strip and flags -S) in  /nix/store/qb7p0c6jpp70fs9803gxqpiq3ixf4ni0-matugen-2.2.0/bin
/nix/store/qb7p0c6jpp70fs9803gxqpiq3ixf4ni0-matugen-2.2.0
```
