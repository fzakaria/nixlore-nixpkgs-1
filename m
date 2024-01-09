From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: Add darwin SystemConfiguration
Date: Tue, 09 Jan 2024 09:23:33 +0000
Message-ID: <279771.c1882691641@nixpkgs.nixlore.dev>
In-Reply-To: <279771@nixpkgs.nixlore.dev>
References: <279771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279771#issuecomment-1882691641
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
thedavidmeister@davids-iMac rainix % nix develop                        
warning: Git tree '/Users/thedavidmeister/Code/rainix' is dirty
warning: updating lock file '/Users/thedavidmeister/Code/rainix/flake.lock':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/2da337b5578e8173f59aaf8bd185f3b91a6d9de7' (2024-01-09)
  → 'github:nixos/nixpkgs/8c8d2ccce5cce05d03887b27b47a3bfb87eacef6' (2024-01-09)
warning: Git tree '/Users/thedavidmeister/Code/rainix' is dirty
error: builder for '/nix/store/5cja47cfni3rfbzakxzcrclclr373xix-tauri-1.5.4.drv' failed with exit code 101;
       last 10 log lines:
       >
       > warning: `tauri-cli` (lib) generated 2 warnings
       > error: linking with `/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
       >   |
       >   = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/y24qqyfbnnxza5841hd9hnda5icmzymq-rustc-1.74.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/30m4ghksg1dlnwfy3qybfixjwnrhgrh9-cargo-1.74.0/bin:/nix/store/6a8n27y9r10pnr653344yybxr4qpd7g9-cargo-auditable-0.6.1/bin:/nix/store/xanxf5bwj0ddd7q34jlafask4475vvpr-pkg-config-wrapper-0.29.2/bin:/nix/store/rp517rlw5kbxcwm382ap5lg0jvn4nakr-auditable-cargo-1.74.0/bin:/nix/store/30m4ghksg1dlnwfy3qybfixjwnrhgrh9-cargo-1.74.0/bin:/nix/store/i2q9ff0fpgr20zza6kr6nlpki6mn43if-rustc-wrapper-1.74.0/bin:/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin:/nix/store/3vzbr8yb4c233lhi1qz78b8kaaxrjqcj-clang-16.0.6/bin:/nix/store/pzajj7gw0nazs3vzp6jld53q8ird5izr-coreutils-9.4/bin:/nix/store/0i7w6qsij8akg6h39qn67w9ig5hirv1a-cctools-binutils-darwin-wrapper-16.0.6-973.0.1/bin:/nix/store/i4sfjfz08vmnrj84asl2j5imakga12za-cctools-binutils-darwin-16.0.6-973.0.1/bin:/nix/store/pzajj7gw0nazs3vzp6jld53q8ird5izr-coreutils-9.4/bin:/nix/store/6x5inimwy8rlvf678yy080zccbw71alb-findutils-4.9.0/bin:/nix/store/01bzxsyn8dqz9fsdhp9r6ya796g5ydmf-diffutils-3.10/bin:/nix/store/9z9k8dwhhiryr7z2pz70zca0vwa15yqc-gnused-4.9/bin:/nix/store/zsm4xd527427rnjfnvfhvsld2n57b822-gnugrep-3.11/bin:/nix/store/hhc2x65zvp89lh15grqk21r6dcvifggy-gawk-5.2.2/bin:/nix/store/gclclfhq9blxp32lv8kxm9iv5060rx5f-gnutar-1.35/bin:/nix/store/crpi4clk07gy760ydbb710f74dy8q6c9-gzip-1.13/bin:/nix/store/qay0pa86lb712162d6m5lyw62iczb71d-bzip2-1.0.8-bin/bin:/nix/store/zc9qsb0rzlw0ckhy7097frcwb4pkfx3d-gnumake-4.4.1/bin:/nix/store/6nxav88iiz0g8m598xy643f8hhdz5kkx-bash-5.2-p21/bin:/nix/store/kizmwlnj40d11ixbap74c0syaqxn05wc-patch-2.7.6/bin:/nix/store/xcy0fr1dangwh9r9isay6fqbg91g5b3h-xz-5.4.5-bin/bin:/nix/store/x1bzwj6pz7f3ajg5y36x07b1328jzx7r-file-5.45/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/vwh2qqal1q101wv4jy40giavp73q0msd-clang-wrapper-16.0.6/bin/cc" "-arch" "arm64" "/private/tmp/nix-build-tauri-1.5.4.drv-0/rustcU4LRYv/symbols.o" "/private/tmp/nix-build-tauri-1.5.4.drv-0/source/tooling/cli/target/aarch64-apple-darwin/release/deps/cargo_tauri-b399a7a0dee433a9.cargo_tauri.8bc1508fc21c95bc-cgu.3.rcgu.o" "-L" "/private/tmp/nix-build-tauri-1.5.4.drv-0/source/tooling/cli/target/aarch64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-tauri-1.5.4.drv-0/source/tooling/cli/target/release/deps" "-L" "/private/tmp/nix-build-tauri-1.5.4.drv-0/source/tooling/cli/target/aarch64-apple-darwin/release/build/ring-a144e74d53e3b6fd/out" "-L" "/private/tmp/nix-build-tauri-1.5.4.drv-0/source/tooling/cli/target/aarch64-apple-darwin/release/build/bzip2-sys-2556bfc5dd9d767f/out/lib" "-L" "/private/tmp/nix-build-tauri-1.5.4.drv-0/source/tooling/cli/target/aarch64-apple-darwin/release/build/zstd-sys-92376e123844ce69/out" "-L" "/nix/store/y24qqyfbnnxza5841hd9hnda5icmzymq-rustc-1.74.0/lib/rustlib/aarch64-apple-darwin/lib" "/private/tmp/nix-build-tauri-1.5.4.drv-0/rustcU4LRYv/libring-4681a2bdd0b770c3.rlib" "/private/tmp/nix-build-tauri-1.5.4.drv-0/rustcU4LRYv/libzstd_sys-cdad3e15de5e96b8.rlib" "/private/tmp/nix-build-tauri-1.5.4.drv-0/rustcU4LRYv/libbzip2_sys-ea051bfcff18846e.rlib" "/nix/store/y24qqyfbnnxza5841hd9hnda5icmzymq-rustc-1.74.0/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-738eb43ff73087cd.rlib" "-framework" "SystemConfiguration" "-framework" "CoreFoundation" "-framework" "CoreFoundation" "-framework" "CoreServices" "-liconv" "-lSystem" "-lc" "-lm" "-L" "/nix/store/y24qqyfbnnxza5841hd9hnda5icmzymq-rustc-1.74.0/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/private/tmp/nix-build-tauri-1.5.4.drv-0/source/tooling/cli/target/aarch64-apple-darwin/release/deps/cargo_tauri-b399a7a0dee433a9" "-Wl,-dead_strip" "-nodefaultlibs" "/private/tmp/nix-build-tauri-1.5.4.drv-0/source/tooling/cli/target/aarch64-apple-darwin/release/deps/cargo_tauri_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
       >   = note: ld: framework not found SystemConfiguration
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >           
       >
       > error: could not compile `tauri-cli` (bin "cargo-tauri") due to previous error
       For full logs, run 'nix log /nix/store/5cja47cfni3rfbzakxzcrclclr373xix-tauri-1.5.4.drv'.
error: 1 dependencies of derivation '/nix/store/44gvrldx2j73l6rymgpnp5gawax62h9l-nix-shell-env.drv' failed to build
```

Hmm still getting this even with the commit above 🤔
