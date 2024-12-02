From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typos: 1.27.3 -> 1.28.1
Date: Mon, 02 Dec 2024 05:23:35 +0000
Message-ID: <360969.c2510607617@nixpkgs.nixlore.dev>
In-Reply-To: <360969@nixpkgs.nixlore.dev>
References: <360969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360969#issuecomment-2510607617
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 360969`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- git-warp-time
- git-warp-time.dev
- git-warp-time.doc
- git-warp-time.man
- sile
- sile.dev
- sile.doc
- sile.man
- typos

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- sile
- sile.dev
- sile.doc
- sile.man

  :white_check_mark: 5 packages built:

- git-warp-time
- git-warp-time.dev
- git-warp-time.doc
- git-warp-time.man
- typos

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- sile
- sile.dev
- sile.doc
- sile.man

  :white_check_mark: 5 packages built:

- git-warp-time
- git-warp-time.dev
- git-warp-time.doc
- git-warp-time.man
- typos

failed in `sile` packages

pr-360969/logs/sile-x86_64-darwin.log
```plaintext
   Compiling rusile v0.15.7 (/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/rusile)
[0m38;5;9merror: linking with `/nix/store/bhqyl2380k1nhwxw58ki7k9rdgnks1bd-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
  [0m38;5;12m|
  [0m38;5;12m= note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/bin:/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/bin
:/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/bin:/nix/store/maqqdiillgv297234j2z7cc1m0qgx5mz-zstd-1.5.6-bin/bin:/nix/store/09zg7h9pc6m2nqb51qr3js2azcwp1aqw-zstd-1.5.6/bin:/nix/store/7spy1pbif3par1zk0n9y1f8rn2rb67yc-pkg-config-wrapper-0.29.2/bin:/nix/store/g6m0gg
pijkm26ygd8vvhyd07sgriz26j-jq-1.7.1-bin/bin:/nix/store/ighhvn60wvid5h3h10fvmsa3qnxw9bnl-cargo-1.82.0/bin:/nix/store/rvq0vrk1m46davhlplbzjii7xprjiiys-rustc-wrapper-1.82.0/bin:/nix/store/psy11xc0yw0h8ms7hkmpjzrwbknxx5fr-lua5.2-luarocks-3.11.1-1/bin:/nix/store/xnkw9xf0fsll7vz55f5ra9jszfp84x6x-zip-3.0/bin:/nix
/store/hwpky1zqgs1hl7zb7ib3m7gb912kkrpg-unzip-6.0/bin:/nix/store/6paqqjczjfv8z2i6qr7gdfq21n0rbglr-cmake-3.30.5/bin:/nix/store/bhqyl2380k1nhwxw58ki7k9rdgnks1bd-clang-wrapper-16.0.6/bin:/nix/store/jcxk2xks7gm0am16yw3kzqwc6lm9bq77-clang-16.0.6/bin:/nix/store/w95g6dz0b7byi4w2mgvmwpl692pilqf1-coreutils-9.5/bin:
/nix/store/s3pyd5x58drzm0yswmgf00va6qv8sacb-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/h8zxz0x9sg80g4zyny8zryjyxb52m19z-cctools-binutils-darwin-1010.6/bin:/nix/store/7sn3hykmkzgngdhjl3apfh1dygrn4n7z-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/pw7sxij5w5d03vjzzmxnlv1wl2glkr8k-luajit-2.
1.1713773202-env/bin:/nix/store/h9kcjw9gjs3yxfa43d2xfiirj72rkrk0-harfbuzz-10.0.1-dev/bin:/nix/store/3n8das6viyfvwfhkkx1z6y7hnfn8ps85-graphite2-1.3.14/bin:/nix/store/hjqpyyhn7ba2fjaq7fh3zv1b1jnqn217-icu4c-74.2-dev/bin:/nix/store/k74yqbslcn1aq6jkvz8raxn1k40d66hv-freetype-2.13.3-dev/bin:/nix/store/azy6wqxqpmi
1zis8dbq8f50h0y9rwvs5-bzip2-1.0.8-bin/bin:/nix/store/qkbhbcwj3kg7phqrw3irq09cl51l2s0g-brotli-1.1.0/bin:/nix/store/sq8nhrsl1kbdr75g1hpvrf2akclasxva-libpng-apng-1.6.43-dev/bin:/nix/store/j2vfn35gm6a0ziawmgydphnlrmh9h6a4-fontconfig-2.15.0-bin/bin:/nix/store/ns9fk2cg2k84c2b10cwassgk44gim2c8-libiconv-107/bin:/n
ix/store/hb2fa5zrq7dskk0hg6f7m6xps5cqvr7j-stylua-0.20.0/bin:/nix/store/sw2j87zhmriwg5lnsl3zbjkrk4g3n603-typos-1.28.1/bin:/nix/store/w95g6dz0b7byi4w2mgvmwpl692pilqf1-coreutils-9.5/bin:/nix/store/f0p3d05w8zfjg22jly7p3m0j6p420k3p-findutils-4.10.0/bin:/nix/store/x7lmcc2iycd24q6xga0pkp9ql1b9liqf-diffutils-3.10/
bin:/nix/store/x1k6ajjhx3diqw3y661w63hlx378wlgl-gnused-4.9/bin:/nix/store/n2xgwfxfvf2skpxc4vp1vjgmky80bjc3-gnugrep-3.11/bin:/nix/store/36akia2yacfjirqz54il8yz7igzkbza5-gawk-5.3.1/bin:/nix/store/mij3k3il21ra506pca3w1gz5g9d6vc3i-gnutar-1.35/bin:/nix/store/i6w5gh3nn79ym0fhhx0bnqkfp23bg0jq-gzip-1.13/bin:/nix/s
tore/azy6wqxqpmi1zis8dbq8f50h0y9rwvs5-bzip2-1.0.8-bin/bin:/nix/store/wqz4s9ij68jmnp7nphvkh22cbfapmk1w-gnumake-4.4.1/bin:/nix/store/fhngvmgagwwxhak8nzrx5vqbg4g4qiac-bash-5.2p37/bin:/nix/store/9jjpkfywwjhk8qas4sy8vh53rxzsyqz9-patch-2.7.6/bin:/nix/store/mhsmv9fxcmx9jsnhx3iv3mvnvvirbkb2-xz-5.6.3-bin/bin:/nix/s
tore/9l0i2zfsnn2hlbw5nfkhrw19xjsa7xyj-file-5.45/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/bhqyl2380k1nhwxw58ki7k9rdgnks1bd-clang-wrapper-16.0.6/bin/cc" "-Wl,-exported_symbols_list" "-Wl,/private/tmp/nix-build-sile-0.15.7.drv-0/rustc0wl2UZ/list" "-arch" "x86_64" "-m64" "/private/tmp/nix-build-sile-0.1
5.7.drv-0/rustc0wl2UZ/symbols.o" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/./target/x86_64-apple-darwin/release/deps/rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/./target/x86_64-apple-darwin/release/deps/rusile.rusile.9290cb97ab143ae9-cgu.1.
rcgu.o" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/./target/x86_64-apple-darwin/release/deps/rusile.5a4x2f5x9ppd5p2kgxhfu9v8g.rcgu.o" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libsile-5f76bdc93a04d17d.rlib" "/private/tmp/nix-build-sile-0.15.7.d
rv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libsemver-e67369a437c0f235.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libclap-70d81663dbf6f0bf.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/dep
s/libclap_builder-25ebfbf721704984.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libterminal_size-b98b7887098f1381.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/librustix-49209275c4632bf3.rlib" "/pri
vate/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libbitflags-70e4b3cc8a7698c2.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/liberrno-1c96c589d9bf3a1e.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/tar
get/x86_64-apple-darwin/release/deps/libstrsim-bf5edacf30d40280.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libanstream-fd08a3c421bdfc47.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libanstyle_que
ry-a59124e5f17d26fc.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libis_terminal_polyfill-26a1d2a6c30d92cb.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libcolorchoice-9a3e5facb01d170c.rlib" "/privat
e/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libanstyle_parse-49c3e0de3203bd7c.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libutf8parse-f41d5ec6ef88215b.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15
.7/target/x86_64-apple-darwin/release/deps/libclap_lex-20e0b3cdc0de4c5f.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libanstyle-ccd47681f7d13c20.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libmlua
-ec6a8e1e6861d241.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libanyhow-59e323292bdba716.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libeither-c082e421b707c295.rlib" "/private/tmp/nix-build-sile-
0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/librustc_hash-6bdc11e94fe34739.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libparking_lot-9695bdea900f2268.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple
-darwin/release/deps/libparking_lot_core-2448da857cee7000.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/liblibc-e3f7ac59cadf2e7c.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libcfg_if-421a81dbc1ad0b
b7.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libsmallvec-3088efbc68083a53.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/liblock_api-36e49ce8cd62f5e7.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-
0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libscopeguard-145c016fbdd01849.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libmlua_sys-8a1a6b2574c468bd.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/releas
e/deps/libnum_traits-8be307524fc5058c.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libbstr-f15e08072cb7d2b7.rlib" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/target/x86_64-apple-darwin/release/deps/libmemchr-49f5d00f84c42325.rlib" "/nix/store
/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libstd-700ae830b7d1ca43.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libpanic_unwind-8e51590db23eb133.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib
/rustlib/x86_64-apple-darwin/lib/libobject-601d2586d02aea41.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libmemchr-a4bdfe31916cc14b.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libaddr2line-92dbaca
b866653c1.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libgimli-6c320ab205f7a69e.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/librustc_demangle-a6b304216560938b.rlib" "/nix/store/4q4nkhz63awg9b6xrp
ahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libstd_detect-fc7c847133b2cb4d.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libhashbrown-ea1caa33b350548d.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64
-apple-darwin/lib/librustc_std_workspace_alloc-d6f4057f570a44f8.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libminiz_oxide-8a598cc7b3935cf5.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libadler-e5
b3d3a694073492.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libunwind-9040e31bc43b13c2.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libcfg_if-56fc03a939f03a05.rlib" "/nix/store/4q4nkhz63awg9b6xrpah
z45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/liblibc-c8b584449bdb9041.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/liballoc-9ef77ec5a2771e74.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwi
n/lib/librustc_std_workspace_core-268f5aaf08107e43.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libcore-4d884133ae4aa257.rlib" "/nix/store/4q4nkhz63awg9b6xrpahz45n4cyb9wvx-rustc-1.82.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-df3bf8574a
3856a3.rlib" "-liconv" "-lSystem" "-lc" "-lm" "-o" "/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7/./target/x86_64-apple-darwin/release/deps/librusile.dylib" "-Wl,-dead_strip" "-dynamiclib" "-Wl,-dylib" "-nodefaultlibs"
  [0m38;5;12m= note: Undefined symbols for architecture x86_64:
            "_luaL_callmeta", referenced from:
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_luaL_checktype", referenced from:
                mlua::state::raw::RawLua::make_userdata_with_metatable::do_call::h9a245977ae87a4e8 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::make_userdata_with_metatable::h9b54df8d707e10f6 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
            "_luaL_error", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h32a0922bd2179520 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h73817ddb3a22f8e1 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h97aed98949a2c720 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hcbeb18ac39507802 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hf6cbef4eb5cdd145 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_luaL_getmetafield", referenced from:
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_luaL_loadbuffer", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
            "_luaL_ref", referenced from:
                mlua::util::error::protect_lua_closure::do_call::ha586f83178c3e412 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h6aca322224788e12 (.llvm.11965775746596731719) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.07.rcgu.o)
            "_lua_call", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::userdata::init_userdata_metatable::do_call::ha4c9bd7b9def7452 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::init_userdata_metatable::do_call::hefa76d79876a7727 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
               (maybe you meant: mlua::util::error::protect_lua_call::h8681c8ae1221bfae)
            "_lua_checkstack", referenced from:
                _luaopen_rusile in rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o
                mlua::util::error::protect_lua_closure::do_call::h32a0922bd2179520 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h73817ddb3a22f8e1 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h97aed98949a2c720 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hcbeb18ac39507802 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_close", referenced from:
                core::ptr::drop_in_place$LT$alloc..rc..RcBox$LT$mlua..types..sync..inner..ReentrantMutex$LT$mlua..state..raw..RawLua$GT$$GT$$GT$::hd7b1245105af185f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                _$LT$mlua..state..raw..RawLua$u20$as$u20$core..ops..drop..Drop$GT$::drop::h2cb32f18fd166cb5 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                core::ptr::drop_in_place$LT$alloc..rc..Rc$LT$mlua..types..sync..inner..ReentrantMutex$LT$mlua..state..raw..RawLua$GT$$GT$$GT$::h6c25041d9ddc739a in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.12.rcgu.o)
                _$LT$alloc..rc..Rc$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$::drop::hfdbba8f531056a1a in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.12.rcgu.o)
                _$LT$mlua..state..extra..ExtraData$u20$as$u20$core..ops..drop..Drop$GT$::drop::hd6868094bb0a73f7 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.12.rcgu.o)
            "_lua_concat", referenced from:
                mlua_sys::lua51::compat::compat53_findfield::hda819241205939a2 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua_sys::lua51::compat::luaL_traceback::ha2d3e94ade7cf6b8 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_lua_createtable", referenced from:
                mlua::util::error::protect_lua_closure::do_call::hee7873c58742bc2e (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::state::raw::RawLua::create_table_with_capacity::h74bdea4a8aaf109f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::make_userdata_with_metatable::do_call::h9a245977ae87a4e8 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::make_userdata_with_metatable::h9b54df8d707e10f6 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h8521e239799bbdd4 (.llvm.11965775746596731719) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.07.rcgu.o)
            "_lua_error", referenced from:
                _luaopen_rusile in rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::error_tostring::hff65e1a78ad49149 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::destructed_error::h2bfde7129aff90e2 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::state::util::callback_error_ext::h02307071d4d78b5e in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::lua_error_impl::h43d369b236b5a731 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                ...
            "_lua_gc", referenced from:
                mlua::state::Lua::gc_collect::do_call::h9086592705ec2423 (.llvm.13947663811947512664) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.14.rcgu.o)
            "_lua_getallocf", referenced from:
                mlua::util::error::protect_lua_call::h8681c8ae1221bfae in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h058ce1038faa4c55 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h1caa7a1a39404651 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h24a285022b1b639d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5a9bc7f0f939d074 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5e61f15111c4ba3f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h69459030e19fd00f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_getfield", referenced from:
                mlua::state::raw::RawLua::make_userdata_with_metatable::h9b54df8d707e10f6 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
            "_lua_getinfo", referenced from:
                mlua_sys::lua51::compat::luaL_traceback::ha2d3e94ade7cf6b8 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_lua_getmetatable", referenced from:
                mlua::state::raw::RawLua::get_userdata_type_id_inner::h6ea1c1b2317a4d76 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::util::userdata::get_internal_userdata::hf8ce21f9590e1836 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::table::Table::has_metatable::hefa0448c8f189eaf (.llvm.9722953567706005123) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.01.rcgu.o)
            "_lua_getstack", referenced from:
                mlua_sys::lua51::compat::luaL_traceback::ha2d3e94ade7cf6b8 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_lua_gettop", referenced from:
                _luaopen_rusile in rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o
                mlua::util::error::protect_lua_call::h8681c8ae1221bfae in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h058ce1038faa4c55 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h1caa7a1a39404651 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h24a285022b1b639d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5a9bc7f0f939d074 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5e61f15111c4ba3f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_insert", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h32a0922bd2179520 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h73817ddb3a22f8e1 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h97aed98949a2c720 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hcbeb18ac39507802 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hf6cbef4eb5cdd145 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_isnumber", referenced from:
                mlua::util::to_string::hb35a802b6cf76cba in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.05.rcgu.o)
            "_lua_isstring", referenced from:
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_lua_newthread", referenced from:
                mlua::util::error::protect_lua_closure::do_call::ha586f83178c3e412 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
            "_lua_newuserdata", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h5944054d772b6b3a (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7f3e073c8ff55096 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hacabbf20324e01ff (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::error_tostring::hff65e1a78ad49149 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::destructed_error::h2bfde7129aff90e2 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::state::util::callback_error_ext::h02307071d4d78b5e in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::state::util::callback_error_ext::PreallocatedFailure::reserve::hfd110625e52b20fb in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                ...
            "_lua_next", referenced from:
                mlua_sys::lua51::compat::compat53_findfield::hda819241205939a2 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_lua_pcall", referenced from:
                mlua::util::error::protect_lua_call::h8681c8ae1221bfae in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h058ce1038faa4c55 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h1caa7a1a39404651 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h24a285022b1b639d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5a9bc7f0f939d074 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5e61f15111c4ba3f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h69459030e19fd00f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_pushboolean", referenced from:
                mlua::util::error::init_error_registry::h6b7e7ca2b0de157a in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::state::raw::RawLua::push_value::h9354f0a606a1e69d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::util::userdata::init_internal_metatable::ha62deb6733ae5aba in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::init_internal_metatable::haab2e9f2da1d9e4e in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::init_internal_metatable::hae81b91e7aa9ea55 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::init_internal_metatable::hb5a0040c9301d056 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::init_userdata_metatable::hfe3f3b64d51f2a5a in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                ...
            "_lua_pushcclosure", referenced from:
                mlua::util::error::protect_lua_call::h8681c8ae1221bfae in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h058ce1038faa4c55 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h1caa7a1a39404651 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h24a285022b1b639d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5a9bc7f0f939d074 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5e61f15111c4ba3f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h69459030e19fd00f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_pushfstring", referenced from:
                mlua_sys::lua51::compat::luaL_traceback::ha2d3e94ade7cf6b8 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_lua_pushinteger", referenced from:
                mlua::state::raw::RawLua::push_value::h9354f0a606a1e69d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::userdata::registry::UserDataRegistry$LT$T$GT$::box_method::_$u7b$$u7b$closure$u7d$$u7d$::h27fb99c1bdd9376a (.llvm.6275858238451041789) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.00.rcgu.o)
                mlua::userdata::registry::UserDataRegistry$LT$T$GT$::box_method::_$u7b$$u7b$closure$u7d$$u7d$::h4fabc6ce3f2f697e (.llvm.6275858238451041789) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.00.rcgu.o)
                mlua::userdata::registry::UserDataRegistry$LT$T$GT$::box_method::_$u7b$$u7b$closure$u7d$$u7d$::hc944ecb24808cc60 (.llvm.6275858238451041789) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.00.rcgu.o)
            "_lua_pushlightuserdata", referenced from:
                _luaopen_rusile in rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o
                mlua::util::error::protect_lua_closure::h058ce1038faa4c55 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h1caa7a1a39404651 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h24a285022b1b639d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5a9bc7f0f939d074 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5e61f15111c4ba3f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h69459030e19fd00f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_pushlstring", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h89b9aecdcf9026d9 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hb84e39e7a3d611f5 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::he324140fdf4fd39f (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua_sys::lua51::compat::compat53_findfield::hda819241205939a2 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua_sys::lua51::compat::luaL_traceback::ha2d3e94ade7cf6b8 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua::state::raw::RawLua::create_string::h355a391493e746bb in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
                ...
            "_lua_pushnil", referenced from:
                mlua::state::raw::RawLua::push_value::h9354f0a606a1e69d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::util::callback_error_ext::PreallocatedFailure::use::h670be4fbefc7c1f5 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::state::util::callback_error_ext::PreallocatedFailure::release::h7a5ce1f6ec048b9b in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::init_userdata_metatable::hfe3f3b64d51f2a5a in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                _$LT$mlua..types..value_ref..ValueRef$u20$as$u20$core..ops..drop..Drop$GT$::drop::he7af5ba7181b40ea in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.13.rcgu.o)
                mlua_sys::lua51::compat::compat53_findfield::hda819241205939a2 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua::state::raw::RawLua::make_userdata_with_metatable::h9b54df8d707e10f6 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
                ...
            "_lua_pushnumber", referenced from:
                mlua::state::raw::RawLua::push_value::h9354f0a606a1e69d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::userdata::registry::UserDataRegistry$LT$T$GT$::box_method::_$u7b$$u7b$closure$u7d$$u7d$::h27fb99c1bdd9376a (.llvm.6275858238451041789) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.00.rcgu.o)
                mlua::userdata::registry::UserDataRegistry$LT$T$GT$::box_method::_$u7b$$u7b$closure$u7d$$u7d$::h4fabc6ce3f2f697e (.llvm.6275858238451041789) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.00.rcgu.o)
                mlua::userdata::registry::UserDataRegistry$LT$T$GT$::box_method::_$u7b$$u7b$closure$u7d$$u7d$::hc944ecb24808cc60 (.llvm.6275858238451041789) in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.00.rcgu.o)
            "_lua_pushthread", referenced from:
                mlua::state::raw::RawLua::init_from_ptr::heae19c1064d95484 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
            "_lua_pushvalue", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::h6b7e7ca2b0de157a in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::rawset_field::hea9d75abd0486df6 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.05.rcgu.o)
                mlua::state::raw::RawLua::push_value::h9354f0a606a1e69d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::stack_value::h04cf491455855ce0 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::push_userdata_metatable::return_field::h87548abb716ee70a in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                ...
            "_lua_rawequal", referenced from:
                mlua_sys::lua51::compat::compat53_findfield::hda819241205939a2 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_lua_rawget", referenced from:
                _luaopen_rusile in rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o
                mlua::util::error::protect_lua_closure::do_call::hb84e39e7a3d611f5 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::error_tostring::hff65e1a78ad49149 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::destructed_error::h2bfde7129aff90e2 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::state::raw::RawLua::init_from_ptr::heae19c1064d95484 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::util::callback_error_ext::h02307071d4d78b5e in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::push_internal_userdata::h2a9da26ce9234108 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                ...
            "_lua_rawgeti", referenced from:
                mlua::state::raw::RawLua::make_userdata_with_metatable::h9b54df8d707e10f6 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
            "_lua_rawset", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h32a0922bd2179520 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h73817ddb3a22f8e1 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h97aed98949a2c720 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hcbeb18ac39507802 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::he324140fdf4fd39f (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_remove", referenced from:
                mlua::util::error::protect_lua_call::h8681c8ae1221bfae in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h058ce1038faa4c55 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h1caa7a1a39404651 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h24a285022b1b639d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5a9bc7f0f939d074 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h5e61f15111c4ba3f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::h69459030e19fd00f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_replace", referenced from:
                mlua::state::util::callback_error_ext::PreallocatedFailure::use::h670be4fbefc7c1f5 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::state::util::callback_error_ext::PreallocatedFailure::release::h7a5ce1f6ec048b9b in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::state::util::ref_stack_pop::h3883ba0b3f98f706 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                _$LT$mlua..types..value_ref..ValueRef$u20$as$u20$core..ops..drop..Drop$GT$::drop::he7af5ba7181b40ea in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.13.rcgu.o)
                mlua_sys::lua51::compat::lua_rotate::h4770a2e270fac22d in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua_sys::lua51::compat::luaL_traceback::ha2d3e94ade7cf6b8 in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                ...
            "_lua_setfenv", referenced from:
                mlua::state::raw::RawLua::make_userdata_with_metatable::do_call::h9a245977ae87a4e8 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::make_userdata_with_metatable::h9b54df8d707e10f6 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
            "_lua_setmetatable", referenced from:
                _luaopen_rusile in rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o
                mlua::util::error::init_error_registry::error_tostring::hff65e1a78ad49149 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::destructed_error::h2bfde7129aff90e2 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::state::util::callback_error_ext::h02307071d4d78b5e in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::push_internal_userdata::h2a9da26ce9234108 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::push_internal_userdata::h8da04e19930aa27f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::util::userdata::push_internal_userdata::h9918a98472047d81 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                ...
            "_lua_settable", referenced from:
                mlua::table::Table::set_protected::do_call::he9c3d1d617fbafef in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.01.rcgu.o)
            "_lua_settop", referenced from:
                _luaopen_rusile in rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o
                mlua::util::error::pop_error::h6c0c7070b5981235 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h32a0922bd2179520 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h5944054d772b6b3a (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h73817ddb3a22f8e1 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_toboolean", referenced from:
                mlua::util::to_string::hb35a802b6cf76cba in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.05.rcgu.o)
                mlua::state::raw::RawLua::stack_value::h04cf491455855ce0 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
            "_lua_tolstring", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h89b9aecdcf9026d9 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::ha9f1bdee00a1950b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::hb84e39e7a3d611f5 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::he324140fdf4fd39f (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::to_string::hb35a802b6cf76cba in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.05.rcgu.o)
                mlua::traits::FromLua::from_stack_arg::h3c34aeaf62f44db8 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.02.rcgu.o)
                mlua::state::Lua::coerce_string::h4a343ee87b827f11 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.14.rcgu.o)
                ...
            "_lua_tonumber", referenced from:
                mlua::util::to_string::hb35a802b6cf76cba in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.05.rcgu.o)
                mlua::state::raw::RawLua::stack_value::h04cf491455855ce0 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
            "_lua_topointer", referenced from:
                mlua::util::to_string::hb35a802b6cf76cba in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.05.rcgu.o)
                mlua::state::raw::RawLua::init_from_ptr::heae19c1064d95484 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::get_userdata_type_id_inner::h6ea1c1b2317a4d76 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::util::userdata::get_internal_userdata::hf8ce21f9590e1836 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::state::extra::ExtraData::init::h99d328ffb7daeb09 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.12.rcgu.o)
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua::state::raw::RawLua::make_userdata_with_metatable::h9b54df8d707e10f6 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
                ...
            "_lua_tothread", referenced from:
                mlua::state::raw::RawLua::stack_value::h04cf491455855ce0 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
            "_lua_touserdata", referenced from:
                mlua::util::error::protect_lua_closure::do_call::h32a0922bd2179520 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h3fd83150a5f6abb4 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h5944054d772b6b3a (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h73817ddb3a22f8e1 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7cea5c788ac5ed3b (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h7f3e073c8ff55096 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::protect_lua_closure::do_call::h89b9aecdcf9026d9 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                ...
            "_lua_type", referenced from:
                _luaopen_rusile in rusile.rusile.9290cb97ab143ae9-cgu.0.rcgu.o
                mlua::util::error::protect_lua_closure::do_call::hb84e39e7a3d611f5 (.llvm.11443352274487856352) in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::error_tostring::hff65e1a78ad49149 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::error::init_error_registry::destructed_error::h2bfde7129aff90e2 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.00.rcgu.o)
                mlua::util::to_string::hb35a802b6cf76cba in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.05.rcgu.o)
                mlua::state::raw::RawLua::init_from_ptr::heae19c1064d95484 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::stack_value::h04cf491455855ce0 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                ...
            "_lua_typename", referenced from:
                mlua::util::to_string::hb35a802b6cf76cba in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.05.rcgu.o)
                mlua_sys::lua51::compat::luaL_tolstring::h40d46f3059b046ba in libmlua_sys-8a1a6b2574c468bd.rlib(mlua_sys-8a1a6b2574c468bd.mlua_sys.152710c3cce1be84-cgu.0.rcgu.o)
                mlua::state::raw::RawLua::get_userdata_type_id::heb7bd10749b1f2a5 in libsile-5f76bdc93a04d17d.rlib(sile-5f76bdc93a04d17d.sile.543a75bcf0b1ff08-cgu.03.rcgu.o)
            "_lua_xmove", referenced from:
                mlua::state::raw::RawLua::create_table_with_capacity::h74bdea4a8aaf109f in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::push_value::h9354f0a606a1e69d in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::stack_value::h04cf491455855ce0 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::raw::RawLua::create_callback::hc316228e6b636405 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.03.rcgu.o)
                mlua::state::util::callback_error_ext::PreallocatedFailure::use::h670be4fbefc7c1f5 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::state::util::callback_error_ext::PreallocatedFailure::release::h7a5ce1f6ec048b9b in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.11.rcgu.o)
                mlua::state::Lua::coerce_string::h4a343ee87b827f11 in libmlua-ec6a8e1e6861d241.rlib(mlua-ec6a8e1e6861d241.mlua.55c10ab6721cdbea-cgu.14.rcgu.o)
                ...
          ld: symbol(s) not found for architecture x86_64
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
          
 
error: could not compile `rusile` (lib) due to 1 previous error
install: cannot stat './target/x86_64-apple-darwin/release/librusile.so': No such file or directory
make[2]: *** [Makefile:1976: rusile.so] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7'
make[1]: *** [Makefile:1182: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-sile-0.15.7.drv-0/sile-0.15.7'
make: *** [Makefile:768: all] Error 2
```
However it is already failed in trunk. https://hydra.nixos.org/eval/1810245?filter=sile&compare=1810238&full=#tabs-still-fail

Looks like introduced in 0.15.6 https://github.com/NixOS/nixpkgs/pull/355895

https://hydra.nixos.org/build/278406114
https://hydra.nixos.org/build/279510156
