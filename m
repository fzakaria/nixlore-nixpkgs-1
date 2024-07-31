From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: limine
Date: Wed, 31 Jul 2024 19:27:17 +0000
Message-ID: <331357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331357
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *limine*

### Build log
```
sourcing setup hook '/nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8/nix-support/setup-hook'
sourcing setup hook '/nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8/nix-support/setup-hook'
sourcing setup hook '/nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42/nix-support/setup-hook'
sourcing setup hook '/nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
sourcing setup hook '/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42/nix-support/setup-hook'
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a68pair4h4p5msl6m3lsqvfiaxp163ih-llvm-binutils-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/v39mysip3yjpvddmsyj6pfvdhwgmak4m-clang-wrapper-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/4ns0fv6mcwlf57kb86l1i9610p0n3f4d-lld-18.1.8-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/hfkss3fhs6jdb8kb4789v29bggbbrw95-lld-18.1.8-lib
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zkdpy5qkln24zgh2lw7ma0mac88w5a89-lld-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5gkczjkai5lwdjqnvfn6xa2yvfas6kxw-mtools-4.0.44
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4mwhsbyp8xzy7ff85h6vz6bgjqbb3s1-nasm-2.16.03
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b9gwhwgzrm0mjpckkqlv66idb0y4753a-compiler-rt-libc-18.1.8-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/nb6j4ddkynca334kyrj4qhg5gnari16p-compiler-rt-libc-18.1.8
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/066dhjhld5449lk18j11p7kz7xxaaicz-limine-7.9.1.tar.gz
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/066dhjhld5449lk18j11p7kz7xxaaicz-limine-7.9.1.tar.gz
source root is limine-7.9.1
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
setting SOURCE_DATE_EPOCH to timestamp 1719671286 of file limine-7.9.1/version
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/i1x9sidnvhhbbha2zhgpxkhpysw6ajmr-bash-5.2p26/bin/sh"
configure flags: --prefix=/nix/store/n0pcwvfmk31x3wq9bmgx6kiki11w5mzj-limine-7.9.1 --bindir=/nix/store/n0pcwvfmk31x3wq9bmgx6kiki11w5mzj-limine-7.9.1/bin --sbindir=/nix/store/n0pcwvfmk31x3wq9bmgx6kiki11w5mzj-limine-7.9.1/sbin --includedir=/nix/store/n3vcxmlj60ychv9rx73l66dfi142kvvr-limine-7.9.1-dev/include --oldincludedir=/nix/store/n3vcxmlj60ychv9rx73l66dfi142kvvr-limine-7.9.1-dev/include --mandir=/nix/store/2q8sjysbppj46mq74m317vzs6pr5y0yk-limine-7.9.1-man/share/man --infodir=/nix/store/n0pcwvfmk31x3wq9bmgx6kiki11w5mzj-limine-7.9.1/share/info --docdir=/nix/store/nkbh4hk40wsnjfb8h5ia8bk8rsp4yhjw-limine-7.9.1-doc/share/doc/limine --libdir=/nix/store/n0pcwvfmk31x3wq9bmgx6kiki11w5mzj-limine-7.9.1/lib --libexecdir=/nix/store/n0pcwvfmk31x3wq9bmgx6kiki11w5mzj-limine-7.9.1/libexec --localedir=/nix/store/n0pcwvfmk31x3wq9bmgx6kiki11w5mzj-limine-7.9.1/share/locale --enable-all
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking for a race-free mkdir -p... /nix/store/cnknp3yxfibxjhila0sjd1v3yglqssng-coreutils-9.5/bin/mkdir -p
checking for a BSD-compatible install... /nix/store/cnknp3yxfibxjhila0sjd1v3yglqssng-coreutils-9.5/bin/install -c
checking for a sed that does not truncate output... /nix/store/9zsm74npdqq2lgjzavlzaqrz8x44mq9d-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/k8zpadqbwqwalggnhqi74gdgrlf3if9l-gnugrep-3.11/bin/grep
checking for gawk... gawk
checking for find... yes
checking for strip... yes
checking for pkg-config... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for stdint.h... (cached) yes
checking for stddef.h... yes
checking for stdbool.h... yes
checking for limits.h... yes
checking for inttypes.h... (cached) yes
checking for stdio.h... (cached) yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for clang (i686)... yes
checking for ld.lld (i686)... yes
checking for llvm-objcopy (i686)... yes
checking for llvm-objdump (i686)... yes
checking for llvm-readelf (i686)... yes
checking for clang (i686)... yes
checking for ld.lld (i686)... yes
checking for llvm-objcopy (i686)... yes
checking for llvm-objdump (i686)... yes
checking for clang (x86_64)... yes
checking for ld.lld (x86_64)... yes
checking for llvm-objcopy (x86_64)... yes
checking for llvm-objdump (x86_64)... yes
checking for clang (aarch64)... yes
checking for ld.lld (aarch64)... yes
checking for llvm-objcopy (aarch64)... yes
checking for llvm-objdump (aarch64)... yes
checking for clang (riscv64)... yes
checking for ld.lld (riscv64)... yes
checking for llvm-objcopy (riscv64)... yes
checking for llvm-objdump (riscv64)... yes
checking for riscv64-elf-gcc (riscv64)... no
checking for x86_64-unknown-linux-gnu-gcc (riscv64)... yes
checking for x86_64-unknown-linux-gnu-ld (riscv64)... no
checking for gcc (riscv64)... yes
checking for ld (riscv64)... yes
checking for objcopy (riscv64)... yes
checking for objdump (riscv64)... yes
error: could not find any valid toolchain for target 'riscv64'

```
### Notify maintainers
@r-ryantm

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - channels(ariel): `"nixos-23.11"`
 - nixpkgs: `/nix/store/bcghcr9qwqmanpds017w75mcqda4fgab-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331357
