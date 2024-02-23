From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cliff: 1.4.0 -> 2.0.4
Date: Fri, 23 Feb 2024 18:34:45 +0000
Message-ID: <290026.c1961809043@nixpkgs.nixlore.dev>
In-Reply-To: <290026@nixpkgs.nixlore.dev>
References: <290026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290026#issuecomment-1961809043
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed because of a missing framework:

```
   Compiling git-cliff-core v2.0.4 (/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/git-cliff-core)
   Compiling git-cliff v2.0.4 (/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/git-cliff)
error: linking with `/nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/7slk6fy67bnaajynlm4q02lznc709yqw-rustc-1.75.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/qqkszbl164szilwiz0sxjk
798lvrhc52-cargo-1.75.0/bin:/nix/store/2amff00l3n4m52ija7kdiwcysk15764y-cargo-auditable-0.6.1/bin:/nix/store/32zpf5rfnf0f942ka35aiimz1acg7666-auditable-cargo-1.75.0/bin:/nix/store/qqkszbl164szilwiz0sxjk798lvrhc52-c
argo-1.75.0/bin:/nix/store/4j1xc3lq15g9y3vwdspi3g8ygl4xqajf-rustc-wrapper-1.75.0/bin:/nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin:/nix/store/3ijvz3w7ka2wfl3yk77r9c79c0fzb9j9-clang-16.0.6/bin
:/nix/store/qpd69yfix5psmsbv251ky18mc1lxnx70-coreutils-9.4/bin:/nix/store/cwkgbzhwdkjp4sff8m3hbqisd7z333cn-cctools-binutils-darwin-wrapper-16.0.6-973.0.1/bin:/nix/store/79fqcmdsj5prcn7xcmfaj6i0qcrz9s13-cctools-binu
tils-darwin-16.0.6-973.0.1/bin:/nix/store/qpd69yfix5psmsbv251ky18mc1lxnx70-coreutils-9.4/bin:/nix/store/lb9k8p8c8bf8b5v4gayzyx656a8n9cbp-findutils-4.9.0/bin:/nix/store/ri18k5b34qlapg1908afz4z51z1b3fbl-diffutils-3.1
0/bin:/nix/store/g44k88l2xg41bgsdhsw609smypmiz6j7-gnused-4.9/bin:/nix/store/av92p4b35n68p837dqq6jq6gjdk6s19q-gnugrep-3.11/bin:/nix/store/spskfl77py9hyvh3f9sjsqcrbsaiprh0-gawk-5.2.2/bin:/nix/store/ivklia9w69144iys51
7bvbc0d8paj2ai-gnutar-1.35/bin:/nix/store/m7bk558n8sli5z52splzgvrih5gasbvc-gzip-1.13/bin:/nix/store/d6ki959pnsa3w8iydkfjcjrggyplk66i-bzip2-1.0.8-bin/bin:/nix/store/mfygsgqn2jnm14918y96rb7c9avvnpk0-gnumake-4.4.1/bin
:/nix/store/0j90xxj4in0yk2dp7mpvsm8jqd9mrbs3-bash-5.2p26/bin:/nix/store/1s37mqrr4szz2r3fk4hm9rzzgk36jyk6-patch-2.7.6/bin:/nix/store/v4l2p3sm90qyfsfs7kyw1xb629f93z53-xz-5.4.6-bin/bin:/nix/store/69pprys9925xm0byrcb3b
3nk73a7lszw-file-5.45/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/cc" "-arch" "arm64" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/rustc8jKLvc/symbols.
o" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/target/aarch64-apple-darwin/release/deps/git_cliff_mangen-1f7fbe1d9cd5726c.git_cliff_mangen.cb3f111c2f2f7542-cgu.0.rcgu.o" "-L" "/private/tmp/nix-build-git-cl
iff-2.0.4.drv-0/source/target/aarch64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/target/release/deps" "-L" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/target/aarch
64-apple-darwin/release/build/libgit2-sys-f5e0c41cab9fe7d8/out/build" "-L" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/target/aarch64-apple-darwin/release/build/libz-sys-5a3da2e95db611f3/out/lib" "-L" "/pr
ivate/tmp/nix-build-git-cliff-2.0.4.drv-0/source/target/aarch64-apple-darwin/release/build/libz-sys-5a3da2e95db611f3/out/lib" "-L" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/target/aarch64-apple-darwin/re
lease/build/ring-c24e189df6dccc72/out" "-L" "/nix/store/7slk6fy67bnaajynlm4q02lznc709yqw-rustc-1.75.0/lib/rustlib/aarch64-apple-darwin/lib" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/rustc8jKLvc/libring-c24298a3c91aca7e.rlib" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/rustc8jKLvc/liblibgit2_sys-6b939dc8d02a0fdb.rlib" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/rustc8jKLvc/liblibz_sys-6fb70a67283ed56f.rlib" "/nix/store/7slk6fy67bnaajynlm4q02lznc709yqw-rustc-1.75.0/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-218790cf13059131.rlib" "-framework" "SystemConfiguration" "-framework" "CoreFoundation" "-liconv" "-framework" "Security" "-framework" "CoreFoundation" "-liconv" "-lSystem" "-lc" "-lm" "-L" "/nix/store/7slk6fy67bnaajynlm4q02lznc709yqw-rustc-1.75.0/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/target/aarch64-apple-darwin/release/deps/git_cliff_mangen-1f7fbe1d9cd5726c" "-Wl,-dead_strip" "-nodefaultlibs" "/private/tmp/nix-build-git-cliff-2.0.4.drv-0/source/target/aarch64-apple-darwin/release/deps/git_cliff_mangen_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  = note: ld: framework not found SystemConfiguration
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
