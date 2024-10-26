From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql_17: init at 17.0
Date: Sat, 26 Oct 2024 11:58:16 +0000
Message-ID: <351253.c2439550891@nixpkgs.nixlore.dev>
In-Reply-To: <351253@nixpkgs.nixlore.dev>
References: <351253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351253#issuecomment-2439550891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9q013zfhhsri1i0yiy2jvyjygbig5kgy-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > unpacking source archive /nix/store/idm3m7hwx194hcl9lk4ydf56w8v8lw1v-timescaledb_toolkit-1.18.0-vendor.tar.gz
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/timescaledb_toolkit-1.18.0-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargo-pgrx buildPhase
       > error: unexpected argument '--pg17' found
       >
       >   tip: a similar argument exists: '--pg16'
       >
       > Usage: cargo pgrx init <--pg11 <PG11>|--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configu
re-flag <CONFIGURE_FLAG>|--valgrind>
       >
       > For more information, try '--help'.
       For full logs, run 'nix log /nix/store/m8c1zlmjbzylx1ci1x3fy5fivv3yx6d9-timescaledb_toolkit-1.18.0.drv'.
```
```
       > [ 96%] Built target phony_always_runs                                                                                                                            13:43:18 [468/47203]
       > [100%] Linking C shared module lantern.so
       > ./third_party/usearch/include/usearch/index_plugins.hpp:1217:9: loop not vectorized: loop control flow is not understood by vectorizer
       > ld: warning: ./third_party/usearch/include/usearch/index_plugins.hpp:1217:9: loop not vectorized: the optimizer was unable to perform the requested transformation; the transformatio
n might be disabled or specified as part of an unsupported transformation ordering
       > ./third_party/usearch/include/usearch/index_plugins.hpp:1217:9: loop not vectorized: loop control flow is not understood by vectorizer
       > ld: warning: ./third_party/usearch/include/usearch/index_plugins.hpp:1217:9: loop not vectorized: the optimizer was unable to perform the requested transformation; the transformatio
n might be disabled or specified as part of an unsupported transformation ordering
       > ./third_party/usearch/include/usearch/index_plugins.hpp:1217:9: loop not vectorized: loop control flow is not understood by vectorizer
       > ld: warning: ./third_party/usearch/include/usearch/index_plugins.hpp:1217:9: loop not vectorized: the optimizer was unable to perform the requested transformation; the transformatio
n might be disabled or specified as part of an unsupported transformation ordering
       > [100%] Built target lantern
       > /nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash: line 1: /build/source/scripts/link_llvm_objects.sh: cannot execute: required file not found
       > make[2]: *** [CMakeFiles/link_llvm_objects.dir/build.make:70: CMakeFiles/link_llvm_objects] Error 127
       > make[1]: *** [CMakeFiles/Makefile2:124: CMakeFiles/link_llvm_objects.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/ps7mih9n54kfbcixjrb35j548c8r1v9c-postgresql-lantern-0.3.3.drv'.
```
```
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > applying patch /nix/store/6aycak0abnwp2810409yll8280h5fb62-0001-read-clang-flags-from-environment.diff
       > patching file crates/c/build.rs
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargo-pgrx buildPhase
       > error: unexpected argument '--pg17' found
       >
       >   tip: a similar argument exists: '--pg16'
       >
       > Usage: cargo pgrx init <--pg12 <PG12>|--pg13 <PG13>|--pg14 <PG14>|--pg15 <PG15>|--pg16 <PG16>|--base-port <BASE_PORT>|--base-testing-port <BASE_TESTING_PORT>|--configure-flag <CONFI
GURE_FLAG>|--valgrind|--jobs <JOBS>>
       >
       > For more information, try '--help'.
       For full logs, run 'nix log /nix/store/8w349sanqwlnznag33c8bhnlm09gjsc4-pgvecto-rs-0.3.0.drv'.
```
