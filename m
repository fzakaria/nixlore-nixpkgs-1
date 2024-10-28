From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] veilid: 0.3.4 -> 0.4.0
Date: Mon, 28 Oct 2024 20:53:34 +0000
Message-ID: <350106.c2442607414@nixpkgs.nixlore.dev>
In-Reply-To: <350106@nixpkgs.nixlore.dev>
References: <350106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350106#issuecomment-2442607414
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: package `veilid-cli v0.4.0 (/build/source/veilid-cli)` cannot be built because it requires rustc 1.81.0 or newer, while the currently active rustc version is 1.77.2

error: builder for '/nix/store/bi0gdv28fmfa9ai6fl2smq4rdqi5ax9c-veilid-0.4.0.drv' failed with exit code 101;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9nnbx17j6riz5m42hf8znasxq8isgsn9-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > ++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0/bin/cc HOST_CXX=/nix/store/r6k305g2rn0qqkvdxfvzqg7mhh7rw679-gcc-wrapper-13.2.0/bin/c++ cargo build -j 16 --target x86_64-unknown-linux-gnu --frozen --profile release --workspace
       > warning: /build/source/veilid-tools/Cargo.toml: unused manifest key: lints.rust.unexpected_cfgs.check-cfg
       > error: package `veilid-cli v0.4.0 (/build/source/veilid-cli)` cannot be built because it requires rustc 1.81.0 or newer, while the currently active rustc version is 1.77.2
       >
       For full logs, run 'nix log /nix/store/bi0gdv28fmfa9ai6fl2smq4rdqi5ax9c-veilid-0.4.0.drv'.
```
