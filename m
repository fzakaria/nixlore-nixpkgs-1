From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier: init at 1.2.3
Date: Mon, 23 Sep 2024 07:34:35 +0000
Message-ID: <339616.c2367433726@nixpkgs.nixlore.dev>
In-Reply-To: <339616@nixpkgs.nixlore.dev>
References: <339616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339616#issuecomment-2367433726
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 339616` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build:

```
error: builder for '/nix/store/9qay4s6gi0n6rkhrgs42hpk06szr6w5g-easytier-1.2.3.drv' failed with exit code 101;
       last 10 log lines:
       > warning: build failed, waiting for other jobs to finish...
       > error: linking with `/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
       >   |
       >   = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/936pxmssyhsdamkagi1ir7cxz0ldfkql-rustc-1.80.1/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/936pxmssyhsdamkagi1ir7cxz0ldfkql-rustc-1.80.1/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/936pxmssyhsdamkagi1ir7cxz0ldfkql-rustc-1.80.1/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/idfq37bavykpfahg0q8cpawj90sckagq-cargo-1.80.1/bin:/nix/store/wnllanmkgvky57cd0p082w4y99x7m8zd-cargo-auditable-0.6.2/bin:/nix/store/bh26nkj0y3q5a8mxb23w3ajbsa113kqq-protobuf-25.4/bin:/nix/store/s0spffswbklzf4jj4hg2b0d9wxyig67j-auditable-cargo-1.80.1/bin:/nix/store/idfq37bavykpfahg0q8cpawj90sckagq-cargo-1.80.1/bin:/nix/store/3gggf0knmsc6srxq89gm424rffwma6rv-rustc-wrapper-1.80.1/bin:/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin:/nix/store/ydjx24wmcpcgkjgn0l1nr1hgb2adny7b-clang-16.0.6/bin:/nix/store/1l41471x6rlf7l544s1bxkqqgpprd28m-coreutils-9.5/bin:/nix/store/gd1a3hsa7mdvlijbx6d1bibjfn215nbk-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/8qxrkah3ylxzqbpgilmyqvrddrzzyr63-cctools-binutils-darwin-1010.6/bin:/nix/store/1l41471x6rlf7l544s1bxkqqgpprd28m-coreutils-9.5/bin:/nix/store/6iir6ljd4yan81glr5wh3zc9x5l0fwdj-findutils-4.10.0/bin:/nix/store/44byadd2lwqid70aarkjdxqm4bnamiff-diffutils-3.10/bin:/nix/store/671pvppgcdzgdxkbhggb5z1zs3dx096y-gnused-4.9/bin:/nix/store/p57w57nln7yjvj95i9wlx27g7gcnwgga-gnugrep-3.11/bin:/nix/store/cqaf3cx80idg9xrqca65rpm3ax8m2xpq-gawk-5.2.2/bin:/nix/store/8pb64yz6kvipynxwbmj8v3mg42r2ainb-gnutar-1.35/bin:/nix/store/11q17b4qydb1z4lksslmz592ld1fphbb-gzip-1.13/bin:/nix/store/xjfp4zg4vz80yc95zfczw5vc09jjcrgn-bzip2-1.0.8-bin/bin:/nix/store/6mcdimq65bpmk4ccsbwk8zqqv0w57xki-gnumake-4.4.1/bin:/nix/store/iafzjk7zbkqaszqfp6n006vvxjrpn4f6-bash-5.2p32/bin:/nix/store/88lm1zpf550i9jl14nkhmrwfpk57h53h-patch-2.7.6/bin:/nix/store/7vh6m6xky6har0cydkpmlq81l0yqzlbq-xz-5.6.2-bin/bin:/nix/store/ciivdvv31qrccs59v9hryac5jzm53qwi-file-5.45/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/cc" "-arch" "arm64" "/private/tmp/nix-build-easytier-1.2.3.drv-0/rustcG787jd/symbols.o" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/aarch64-apple-darwin/release/deps/easytier_core-8cb86b410d44c671.easytier_core.3b6b38a28a3c5e83-cgu.0.rcgu.o" "-L" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/aarch64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/release/deps" "-L" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/aarch64-apple-darwin/release/build/ring-01761401bd6a7ecd/out" "-L" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/aarch64-apple-darwin/release/build/mimalloc-rust-sys-e949de6902c24768/out" "-L" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/aarch64-apple-darwin/release/build/network-interface-74adab19f498a986/out" "-L" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/aarch64-apple-darwin/release/build/ring-537c4a3c997aaf79/out" "-L" "/nix/store/936pxmssyhsdamkagi1ir7cxz0ldfkql-rustc-1.80.1/lib/rustlib/aarch64-apple-darwin/lib" "/private/tmp/nix-build-easytier-1.2.3.drv-0/rustcG787jd/libring-ddd0cad00f9eb221.rlib" "/private/tmp/nix-build-easytier-1.2.3.drv-0/rustcG787jd/libmimalloc_rust_sys-e97e30b45e15cb0a.rlib" "/private/tmp/nix-build-easytier-1.2.3.drv-0/rustcG787jd/libnetwork_interface-7b0a2f20fd11cedf.rlib" "/private/tmp/nix-build-easytier-1.2.3.drv-0/rustcG787jd/libring-3c23d3bf5abdfb5c.rlib" "/nix/store/936pxmssyhsdamkagi1ir7cxz0ldfkql-rustc-1.80.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-49429d6710111059.rlib" "-framework" "CoreFoundation" "-framework" "Security" "-framework" "CoreFoundation" "-liconv" "-lSystem" "-lc" "-lm" "-L" "/nix/store/936pxmssyhsdamkagi1ir7cxz0ldfkql-rustc-1.80.1/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/aarch64-apple-darwin/release/deps/easytier_core-8cb86b410d44c671" "-Wl,-dead_strip" "-nodefaultlibs" "/private/tmp/nix-build-easytier-1.2.3.drv-0/source/target/aarch64-apple-darwin/release/deps/easytier_core_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
       >   = note: ld: framework not found Security
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > warning: `easytier` (bin "easytier-core") generated 1 warning (1 duplicate)
       > error: could not compile `easytier` (bin "easytier-core") due to 1 previous error; 1 warning emitted
       For full logs, run 'nix log /nix/store/9qay4s6gi0n6rkhrgs42hpk06szr6w5g-easytier-1.2.3.drv'.
error: 1 dependencies of derivation '/nix/store/d8gkpb23gk7ib52rrynma3y1hm0nyj1j-review-shell.drv' failed to build
```
