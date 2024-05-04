From: "RaySlash" <RaySlash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yofi: init at 0.2.2
Date: Sat, 04 May 2024 03:48:53 +0000
Message-ID: <308481.c2093993234@nixpkgs.nixlore.dev>
In-Reply-To: <308481@nixpkgs.nixlore.dev>
References: <308481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308481#issuecomment-2093993234
X-GitHub-Login: RaySlash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Tests

 Output of `nix-build -A yofi`
```
❯ nix-build -A yofi
this derivation will be built:
  /nix/store/8rk6yj79fscmk3dk1n4q0fr40map6s2l-yofi-0.2.2.drv
these 3 paths will be fetched (0.30 MiB download, 2.41 MiB unpacked):
  /nix/store/028x6ll5wksyfkny3zzpyxzqm5za0aak-auto-patchelf-hook
  /nix/store/9dwz6cmq88c1s3ja4x7i981gqhwf8b16-python3-3.11.9-env
  /nix/store/lrn04iwp1iavcrasp83zmjz1x0r27y3c-python3.11-pyelftools-0.30
copying path '/nix/store/lrn04iwp1iavcrasp83zmjz1x0r27y3c-python3.11-pyelftools-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/9dwz6cmq88c1s3ja4x7i981gqhwf8b16-python3-3.11.9-env' from 'https://cache.nixos.org'...
copying path '/nix/store/028x6ll5wksyfkny3zzpyxzqm5za0aak-auto-patchelf-hook' from 'https://cache.nixos.org'...
building '/nix/store/8rk6yj79fscmk3dk1n4q0fr40map6s2l-yofi-0.2.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/0pvw34gz4cg7a8g5ch0ykl4hnsb0983f-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/j3zd16rgz6w39fsfnnwcxkzjxgzivaaz-yofi-0.2.2-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/yofi-0.2.2-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/4kwk49k8rc8cg8c387kbbjcrl8i0y693-gcc-wrapper-13.2.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/4kwk49k8rc8cg8c387kbbjcrl8i0y693-gcc-wrapper-13.2.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/4kwk49k8rc8cg8c387kbbjcrl8i0y693-gcc-wrapper-13.2.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/4kwk49k8rc8cg8c387kbbjcrl8i0y693-gcc-wrapper-13.2.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/4kwk49k8rc8cg8c387kbbjcrl8i0y693-gcc-wrapper-13.2.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/4kwk49k8rc8cg8c387kbbjcrl8i0y693-gcc-wrapper-13.2.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/4kwk49k8rc8cg8c387kbbjcrl8i0y693-gcc-wrapper-13.2.0/bin/cc HOST_CXX=/nix/store/4kwk49k8rc8cg8c387kbbjcrl8i0y693-gcc-wrapper-13.2.0/bin/c++ cargo build -j 12 --target x86_64-unknown-linux-gnu --frozen --profile release
   Compiling proc-macro2 v1.0.78
   Compiling unicode-ident v1.0.12
   Compiling cfg-if v1.0.0
   Compiling pkg-config v0.3.30
   Compiling log v0.4.21
   Compiling version_check v0.9.4
   Compiling bitflags v2.4.2
   Compiling autocfg v1.1.0
   Compiling smallvec v1.13.1
   Compiling serde v1.0.197
   Compiling rustix v0.38.31
   Compiling linux-raw-sys v0.4.13
   Compiling libloading v0.8.3
   Compiling libc v0.2.153
   Compiling dlib v0.5.2
   Compiling cc v1.0.90
   Compiling once_cell v1.19.0
   Compiling arrayvec v0.7.4
   Compiling memchr v2.7.1
   Compiling downcast-rs v1.2.0
   Compiling scoped-tls v1.0.1
   Compiling ahash v0.8.11
   Compiling simd-adler32 v0.3.7
   Compiling crc32fast v1.4.0
   Compiling thiserror v1.0.57
   Compiling libm v0.2.8
   Compiling zerocopy v0.7.32
   Compiling adler v1.0.2
   Compiling miniz_oxide v0.7.2
   Compiling wayland-sys v0.31.1
   Compiling num-traits v0.2.18
   Compiling slab v0.4.9
   Compiling pin-project-lite v0.2.13
   Compiling tracing-core v0.1.32
   Compiling quote v1.0.35
   Compiling quick-xml v0.31.0
   Compiling float-cmp v0.9.0
   Compiling allocator-api2 v0.2.16
   Compiling strict-num v0.1.1
   Compiling syn v2.0.52
   Compiling tracing v0.1.40
   Compiling flate2 v1.0.28
   Compiling yeslogic-fontconfig-sys v5.0.0
   Compiling hashbrown v0.14.3
   Compiling error-chain v0.12.4
   Compiling powerfmt v0.2.0
   Compiling arrayref v0.3.7
   Compiling deranged v0.3.11
   Compiling wayland-scanner v0.31.1
   Compiling wayland-backend v0.3.3
   Compiling fdeflate v0.3.4
   Compiling kurbo v0.10.4
   Compiling match_cfg v0.1.0
   Compiling time-core v0.1.2
   Compiling siphasher v0.3.11
   Compiling cfg_aliases v0.1.1
   Compiling syn v1.0.109
   Compiling bitflags v1.3.2
   Compiling num_threads v0.1.7
   Compiling equivalent v1.0.1
   Compiling num-conv v0.1.0
   Compiling itoa v1.0.10
   Compiling indexmap v2.2.5
   Compiling png v0.17.13
   Compiling nix v0.28.0
   Compiling svgtypes v0.14.0
   Compiling time v0.3.34
   Compiling euclid v0.22.9
   Compiling memmap2 v0.8.0
   Compiling hostname v0.3.1
   Compiling cstr v0.2.11
   Compiling smithay-client-toolkit v0.18.1
   Compiling kurbo v0.9.5
   Compiling simplecss v0.2.1
   Compiling xmlwriter v0.1.0
   Compiling imagesize v0.12.0
   Compiling either v1.10.0
   Compiling cursor-icon v1.1.0
   Compiling pico-args v0.5.0
   Compiling winnow v0.6.5
   Compiling serde_derive v1.0.197
   Compiling bytemuck_derive v1.5.0
   Compiling thiserror-impl v1.0.57
   Compiling roxmltree v0.19.0
   Compiling bytemuck v1.14.3
   Compiling minimal-lexical v0.2.1
   Compiling tiny-skia-path v0.11.4
   Compiling polling v3.5.0
   Compiling xkeysym v0.2.0
   Compiling xcursor v0.3.5
   Compiling calloop v0.12.4
   Compiling regex-syntax v0.8.2
   Compiling wayland-client v0.31.2
   Compiling anyhow v1.0.80
   Compiling base64 v0.21.7
   Compiling data-url v0.3.1
   Compiling fontconfig v0.8.0
   Compiling regex-automata v0.4.6
   Compiling usvg v0.40.0
   Compiling xkbcommon v0.7.0
   Compiling wayland-csd-frame v0.3.0
   Compiling wayland-protocols v0.31.2
   Compiling calloop-wayland-source v0.2.0
   Compiling wayland-cursor v0.31.1
   Compiling tiny-skia v0.11.4
   Compiling nom v7.1.3
   Compiling rgb v0.8.37
   Compiling syslog v6.1.0
   Compiling lyon_geom v1.0.5
   Compiling memmap2 v0.9.4
   Compiling tini v1.3.0
   Compiling ttf-parser v0.20.0
   Compiling argh_shared v0.1.12
   Compiling argh_derive v0.1.12
   Compiling toml_datetime v0.6.5
   Compiling serde_spanned v0.6.5
   Compiling toml_edit v0.22.6
   Compiling wayland-protocols-wlr v0.2.0
   Compiling sw-composite v0.7.16
   Compiling typed-arena v2.0.2
   Compiling fontdue v0.8.0
   Compiling argh v0.1.12
   Compiling raqote v0.8.3
   Compiling toml v0.8.10
   Compiling freedesktop-icon-lookup v0.1.3
   Compiling defaults v0.2.0
   Compiling freedesktop_entry_parser v1.3.0
   Compiling resvg v0.40.0
   Compiling regex v1.10.3
   Compiling fern v0.6.2
   Compiling itertools v0.12.1
   Compiling oneshot v0.1.6
   Compiling sublime_fuzzy v0.7.0
   Compiling levenshtein v1.0.5
   Compiling xdg v2.5.2
   Compiling humantime v2.1.0
   Compiling unicode-segmentation v1.11.0
   Compiling shlex v1.3.0
   Compiling yofi v0.2.2 (/build/source)
    Finished release [optimized] target(s) in 27.31s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
Running phase: checkPhase
Executing cargoCheckHook
++ cargo test -j 12 --profile release --target x86_64-unknown-linux-gnu --frozen -- --test-threads=12 --skip=screen::context::test
   Compiling syn v2.0.52
   Compiling getrandom v0.2.12
   Compiling cfg-if v1.0.0
   Compiling quickcheck_macros v1.0.0
   Compiling rand_core v0.6.4
   Compiling rand v0.8.5
   Compiling quickcheck v1.0.3
   Compiling test-case-core v3.3.1
   Compiling serde_derive v1.0.197
   Compiling bytemuck_derive v1.5.0
   Compiling thiserror-impl v1.0.57
   Compiling test-case-macros v3.3.1
   Compiling test-case v3.3.1
   Compiling bytemuck v1.14.3
   Compiling thiserror v1.0.57
   Compiling tiny-skia-path v0.11.4
   Compiling xkeysym v0.2.0
   Compiling rgb v0.8.37
   Compiling calloop v0.12.4
   Compiling freedesktop_entry_parser v1.3.0
   Compiling freedesktop-icon-lookup v0.1.3
   Compiling calloop-wayland-source v0.2.0
   Compiling usvg v0.40.0
   Compiling tiny-skia v0.11.4
   Compiling xkbcommon v0.7.0
   Compiling smithay-client-toolkit v0.18.1
   Compiling serde v1.0.197
   Compiling resvg v0.40.0
   Compiling argh_shared v0.1.12
   Compiling argh_derive v0.1.12
   Compiling serde_spanned v0.6.5
   Compiling toml_datetime v0.6.5
   Compiling toml_edit v0.22.6
   Compiling argh v0.1.12
   Compiling toml v0.8.10
   Compiling yofi v0.2.2 (/build/source)
    Finished release [optimized] target(s) in 14.24s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/yofi-a90f3bd4f26d2f32)

running 24 tests
test color::tests::deser_color::_3_sym_css ... ok
test color::tests::deser_color::_6_sym_css ... ok
test color::tests::deser_color::_8_sym_css ... ok
test color::tests::deser_color::decimal_number ... ok
test color::tests::deser_color::hex_number ... ok
test desktop::locale::tests::regex_doesnt_match_empty ... ok
test input_parser::tests::test_parse::empty_string ... ok
test input_parser::tests::test_parse::search_string_with_args_then_env ... ok
test input_parser::tests::test_parse::all_but_search_string ... ok
test input_parser::tests::test_parse::search_string_with_env_then_args ... ok
test input_parser::tests::test_parse::search_string ... ok
test input_parser::tests::test_parse::search_string_with_exact_prefix ... ok
test desktop::locale::tests::regex_compiles ... ok
test desktop::locale::tests::regex_matches::lang_modifier ... ok
test desktop::locale::tests::regex_matches::lang_country ... ok
test desktop::locale::tests::regex_matches::lang ... ok
test desktop::locale::tests::regex_matches::lang_country_encoding_modifier ... ok
test input_parser::tests::test_parse::with_all_params ... ok
test input_parser::tests::test_parse::search_string_with_working_dir_then_env_then_args ... ok
test style::tests::from_str_radius ... ok
test desktop::locale::tests::regex_matches::lang_country_encoding ... ok
test style::tests::from_str_margin ... ok
test style::tests::from_str_padding ... ok
test input_parser::tests::test_parse_all ... ok

test result: ok. 24 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/yofi-bc1cf691f0f3dda4)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests yofi

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2
shrinking /nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2/bin/yofi
checking for references to /build/ in /nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2...
patching script interpreter paths in /nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2
stripping (with command strip and flags -S -p) in  /nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [PosixPath('/nix/store/p5jmxmvc6s9la4siimgzjkmzs29dkwg5-fontconfig-2.15.0-lib/lib:/nix/store/vsndcp99h2bzbckf75d7f0fgzwvg4ab8-wayland-1.22.0/lib')],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/d8c0am4jck9188ajr9swx6kmcqrh8zkl-gcc-13.2.0-libgcc/lib'),
          PosixPath('/nix/store/5gj4fdskkwxlqnzrggghc3v9jr42zwlr-libxkbcommon-1.5.0-dev/lib'),
          PosixPath('/nix/store/n7d5jdjml3nrqa0bvp2pi7cjdkxrhb8p-libxkbcommon-1.5.0/lib')],
 'paths': [PosixPath('/nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2/bin/yofi
searching for dependencies of /nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2/bin/yofi
    libxkbcommon.so.0 -> found: /nix/store/n7d5jdjml3nrqa0bvp2pi7cjdkxrhb8p-libxkbcommon-1.5.0/lib
    libgcc_s.so.1 -> found: /nix/store/d8c0am4jck9188ajr9swx6kmcqrh8zkl-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/n7d5jdjml3nrqa0bvp2pi7cjdkxrhb8p-libxkbcommon-1.5.0/lib:/nix/store/d8c0am4jck9188ajr9swx6kmcqrh8zkl-gcc-13.2.0-libgcc/lib:/nix/store/p5jmxmvc6s9la4siimgzjkmzs29dkwg5-fontconfig-2.15.0-lib/lib:/nix/store/vsndcp99h2bzbckf75d7f0fgzwvg4ab8-wayland-1.22.0/lib
auto-patchelf: 0 dependencies could not be satisfied
/nix/store/w876ykmlp6fiwkfhrgsbf9nb2v6cd7ll-yofi-0.2.2
```
  Output of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 308481"`
```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 308481"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/308481/head:refs/nixpkgs-review/1
$ git worktree add /home/smj/.cache/nixpkgs-review/pr-308481-3/nixpkgs 374e9f9db905676fb37d1c53b60e3c818f5b0924
Preparing worktree (detached HEAD 374e9f9db905)
Updating files: 100% (41309/41309), done.
HEAD is now at 374e9f9db905 Merge pull request #308865 from r-ryantm/auto-update/wio
$ git merge --no-commit --no-ff 7147b6bc27446034bda87f596e988ce6863ecd10
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/kj7d4cq02g6xpihvvp9q9f9x9rz0rf5y-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/smj/.cache/nixpkgs-review/pr-308481-3/nixpkgs nixpkgs-overlays=/run/user/1000/tmpvs9ulaby --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/smj/.cache/nixpkgs-review/pr-308481-3/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpjpk9n4p_.nix --argstr attrs-path /home/smj/.cache/nixpkgs-review/pr-308481-3/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/308481

1 package built:
yofi

$ /nix/store/g0hr2dv7ab4agvn0lqq7ss7pb5dbx3fi-nix-2.18.2/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/smj/.cache/nixpkgs-review/pr-308481-3/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpjpk9n4p_.nix --argstr attrs-path /home/smj/.cache/nixpkgs-review/pr-308481-3/attrs.nix --nix-path nixpkgs=/home/smj/.cache/nixpkgs-review/pr-308481-3/nixpkgs nixpkgs-overlays=/run/user/1000/tmpvs9ulaby /nix/store/kj7d4cq02g6xpihvvp9q9f9x9rz0rf5y-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
this path will be fetched (1.08 MiB download, 6.88 MiB unpacked):
  /nix/store/ddnli8jf61g96xlmfgfnav5cf041pq95-bash-interactive-5.2p26
copying path '/nix/store/ddnli8jf61g96xlmfgfnav5cf041pq95-bash-interactive-5.2p26' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-308481-3]$ ll
total 12
-rw-r--r-- 1 smj users  27 May  4 13:45 attrs.nix
drwxr-xr-x 1 smj users  16 May  4 13:45 logs
drwxr-xr-x 1 smj users 326 May  4 13:43 nixpkgs
-rw-r--r-- 1 smj users 221 May  4 13:45 report.json
-rw-r--r-- 1 smj users 194 May  4 13:45 report.md
drwxr-xr-x 1 smj users   8 May  4 13:45 results

[nix-shell:~/.cache/nixpkgs-review/pr-308481-3]$ ./results/yofi/bin/yofi
```
**Edit:** I tested the derivation from  my end and everything works. The app launches and loads my config as well.
