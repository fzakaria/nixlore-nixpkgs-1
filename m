From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Thu, 12 Jun 2025 06:26:30 +0000
Message-ID: <415275.c2965275639@nixpkgs.nixlore.dev>
In-Reply-To: <415275@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#issuecomment-2965275639
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks a lot for your help, much appreciated
argh could not build on aarch64-darwin
```
error: linking with `/nix/store/5qawh29l2yhzj0l9a7ybbb3nzwkpis4a-clang-wrapper-19.1.7/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/diwdlq16s7gjx0bav9528317zi72v8lg-rustc-1.85.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/xwz0y47lcwwhdb7a3kr0l8fxz2j1g61n-binutils-wrapper-2.43.1/bin:/nix/store/n38drlgvh46nbi7vqxbki9mwsmb9n1va-binutils-2.43.1/bin:/nix/store/4idwmksk4s5bdmzl1sz1z17bj0yfqgkj-coreutils-9.6/bin:/nix/store/k07bdm0i0ixhi0l8d5fp3zp6gvkypdsl-cargo-1.85.0/bin:/nix/store/xh4gd0g8j4sfwb4gg164a2hc22i0b7jh-cmake-3.31.5/bin:/nix/store/l2j4vv991n0kl6w1926r1a7ydbk1s986-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/aiaj38lcmq5gvzirdbypqi3rrn19hxnb-libiconv-109/bin:/nix/store/4idwmksk4s5bdmzl1sz1z17bj0yfqgkj-coreutils-9.6/bin:/nix/store/vsia946b1b3bqz3j9cznlibc5l834n5f-findutils-4.10.0/bin:/nix/store/ivq7lckmms63zb2kaqvh3yi0r3aw1292-diffutils-3.10/bin:/nix/store/pj9bj4cczgxwzgvgzjlgz5kzifwsh4ky-gnused-4.9/bin:/nix/store/zdx9494j3rsg81makrh09v8ln5f16gjr-gnugrep-3.11/bin:/nix/store/js9jxkw9h2fw1qrsshlr6i518ih1dkcx-gawk-5.3.1/bin:/nix/store/xhp434ahjnbjp0r68y14zr1205712vpn-gnutar-1.35/bin:/nix/store/p4kmf6jzxpflwxzsiwl3rjvv6yzr21lm-gzip-1.13/bin:/nix/store/h90yqfqg6ix09sv3xxjk83xywk9v6aki-bzip2-1.0.8-bin/bin:/nix/store/cnkfqpa3kyi3mgk0yd8lqbrdysq7j38q-gnumake-4.4.1/bin:/nix/store/3z1jypscq2ld48kl089ywgwd8ri2rjxq-bash-5.2p37/bin:/nix/store/7rxrg62dcclg6yaxxs0z4m8jzv0dzvxk-patch-2.7.6/bin:/nix/store/l083ymlnrn8iqyf8l204kpp24cz6sshm-xz-5.6.4-bin/bin:/nix/store/6dhmi0kl8i6vi3m1j6w23g70c2vhyj5b-file-5.46/bin:/nix/store/09i285aci376jhda46idzcbhn4kjzzyh-rustc-wrapper-1.85.0/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/5qawh29l2yhzj0l9a7ybbb3nzwkpis4a-clang-wrapper-19.1.7/bin/cc" "/private/tmp/nix-build-dfx-assets.drv-0/rustc3voo5a/symbols.o" "<2 object files omitted>" "/private/tmp/nix-build-dfx-assets.drv-0/source/target/debug/deps/{libcc-1ed152854805d165.rlib,libjobserver-5f32db2f4acb0a5c.rlib,liblibc-45638af5fd754202.rlib,libshlex-b25496981a83431c.rlib}" "/nix/store/diwdlq16s7gjx0bav9528317zi72v8lg-rustc-1.85.0/lib/rustlib/aarch64-apple-darwin/lib/{libstd-bb67455f3fbf49dc.rlib,libpanic_unwind-2fa0a59adb5e093a.rlib,libobject-b66eba02b3aced3c.rlib,libmemchr-0b719cadef42d09c.rlib,libaddr2line-a7fadceeab7f22be.rlib,libgimli-514fc4adcfac9177.rlib,librustc_demangle-7e8cb1536374da76.rlib,libstd_detect-7fbbe75aeaed2c83.rlib,libhashbrown-ebac92602c5e36ab.rlib,librustc_std_workspace_alloc-e975ccc4e7052d32.rlib,libminiz_oxide-813343ddd24f5723.rlib,libadler-765199801ee32cb8.rlib,libunwind-e8e622ddb2f6eb8e.rlib,libcfg_if-7488bda2263ff0f1.rlib,liblibc-6461bce1f0a5da8f.rlib,liballoc-cf28ae1aa91b75f2.rlib,librustc_std_workspace_core-a7fa15b9d8322516.rlib,libcore-d39a658d870c33ce.rlib,libcompiler_builtins-32fbb731ca9f4edf.rlib}" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=11.3.0" "-o" "/private/tmp/nix-build-dfx-assets.drv-0/source/target/debug/build/psm-25057241bd9422d5/build_script_build-25057241bd9422d5" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: library not found for -liconv
          clang: error: linker command failed with exit code 1 (use -v to see invocation)


error: could not compile `psm` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: linking with `/nix/store/5qawh29l2yhzj0l9a7ybbb3nzwkpis4a-clang-wrapper-19.1.7/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/diwdlq16s7gjx0bav9528317zi72v8lg-rustc-1.85.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/xwz0y47lcwwhdb7a3kr0l8fxz2j1g61n-binutils-wrapper-2.43.1/bin:/nix/store/n38drlgvh46nbi7vqxbki9mwsmb9n1va-binutils-2.43.1/bin:/nix/store/4idwmksk4s5bdmzl1sz1z17bj0yfqgkj-coreutils-9.6/bin:/nix/store/k07bdm0i0ixhi0l8d5fp3zp6gvkypdsl-cargo-1.85.0/bin:/nix/store/xh4gd0g8j4sfwb4gg164a2hc22i0b7jh-cmake-3.31.5/bin:/nix/store/l2j4vv991n0kl6w1926r1a7ydbk1s986-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/aiaj38lcmq5gvzirdbypqi3rrn19hxnb-libiconv-109/bin:/nix/store/4idwmksk4s5bdmzl1sz1z17bj0yfqgkj-coreutils-9.6/bin:/nix/store/vsia946b1b3bqz3j9cznlibc5l834n5f-findutils-4.10.0/bin:/nix/store/ivq7lckmms63zb2kaqvh3yi0r3aw1292-diffutils-3.10/bin:/nix/store/pj9bj4cczgxwzgvgzjlgz5kzifwsh4ky-gnused-4.9/bin:/nix/store/zdx9494j3rsg81makrh09v8ln5f16gjr-gnugrep-3.11/bin:/nix/store/js9jxkw9h2fw1qrsshlr6i518ih1dkcx-gawk-5.3.1/bin:/nix/store/xhp434ahjnbjp0r68y14zr1205712vpn-gnutar-1.35/bin:/nix/store/p4kmf6jzxpflwxzsiwl3rjvv6yzr21lm-gzip-1.13/bin:/nix/store/h90yqfqg6ix09sv3xxjk83xywk9v6aki-bzip2-1.0.8-bin/bin:/nix/store/cnkfqpa3kyi3mgk0yd8lqbrdysq7j38q-gnumake-4.4.1/bin:/nix/store/3z1jypscq2ld48kl089ywgwd8ri2rjxq-bash-5.2p37/bin:/nix/store/7rxrg62dcclg6yaxxs0z4m8jzv0dzvxk-patch-2.7.6/bin:/nix/store/l083ymlnrn8iqyf8l204kpp24cz6sshm-xz-5.6.4-bin/bin:/nix/store/6dhmi0kl8i6vi3m1j6w23g70c2vhyj5b-file-5.46/bin:/nix/store/09i285aci376jhda46idzcbhn4kjzzyh-rustc-wrapper-1.85.0/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/5qawh29l2yhzj0l9a7ybbb3nzwkpis4a-clang-wrapper-19.1.7/bin/cc" "/private/tmp/nix-build-dfx-assets.drv-0/rustcSLhcMH/symbols.o" "<2 object files omitted>" "/private/tmp/nix-build-dfx-assets.drv-0/source/target/debug/deps/{libcc-1ed152854805d165.rlib,libjobserver-5f32db2f4acb0a5c.rlib,liblibc-45638af5fd754202.rlib,libshlex-b25496981a83431c.rlib}" "/nix/store/diwdlq16s7gjx0bav9528317zi72v8lg-rustc-1.85.0/lib/rustlib/aarch64-apple-darwin/lib/{libstd-bb67455f3fbf49dc.rlib,libpanic_unwind-2fa0a59adb5e093a.rlib,libobject-b66eba02b3aced3c.rlib,libmemchr-0b719cadef42d09c.rlib,libaddr2line-a7fadceeab7f22be.rlib,libgimli-514fc4adcfac9177.rlib,librustc_demangle-7e8cb1536374da76.rlib,libstd_detect-7fbbe75aeaed2c83.rlib,libhashbrown-ebac92602c5e36ab.rlib,librustc_std_workspace_alloc-e975ccc4e7052d32.rlib,libminiz_oxide-813343ddd24f5723.rlib,libadler-765199801ee32cb8.rlib,libunwind-e8e622ddb2f6eb8e.rlib,libcfg_if-7488bda2263ff0f1.rlib,liblibc-6461bce1f0a5da8f.rlib,liballoc-cf28ae1aa91b75f2.rlib,librustc_std_workspace_core-a7fa15b9d8322516.rlib,libcore-d39a658d870c33ce.rlib,libcompiler_builtins-32fbb731ca9f4edf.rlib}" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=11.3.0" "-o" "/private/tmp/nix-build-dfx-assets.drv-0/source/target/debug/build/stacker-789809bb0217bcff/build_script_build-789809bb0217bcff" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: library not found for -liconv
          clang: error: linker command failed with exit code 1 (use -v to see invocation)


error: could not compile `stacker` (build script) due to 1 previous error
note: keeping build directory '/private/tmp/nix-build-dfx-assets.drv-0'
error: builder for '/nix/store/d76v7si4q236g5p74ma60phihrx9a86k-dfx-assets.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/5vbjj02hy7sq4s2a4svzlmpwvf8lrbdb-dfx-0.27.0.drv' failed to build
```
