From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 8.14 -> 8.14.1
Date: Sun, 25 May 2025 11:15:36 +0000
Message-ID: <410446.c2907763417@nixpkgs.nixlore.dev>
In-Reply-To: <410446@nixpkgs.nixlore.dev>
References: <410446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410446#issuecomment-2907763417
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410446`
Commit: `afda1127d595e6c76859e6ecb3b56ec5a6765c49`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- jextract

  :x: 1 package failed to build:

- animeko

  :white_check_mark: 81 packages built:

- alda
- apkeditor
- apkleaks
- apkleaks.dist
- apksigcopier
- apksigcopier.dist
- apksigner
- armitage
- atlauncher
- bandcamp-collection-downloader
- bisq2
- cie-middleware-linux
- coulomb
- crossfire-gridarta
- crossfire-jxclient
- cryptomator
- diffoscope
- diffoscope.dist
- diffoscope.man
- ed-odyssey-materials-helper
- experienced-pixel-dungeon
- fdroidserver
- fdroidserver.dist
- freenet
- freeplane
- freerouting
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm
- gotenberg
- gradle (gradle_8)
- gradle-unwrapped (gradle_8-unwrapped)
- gscan2pdf
- gscan2pdf.man
- jabref
- jadx
- java-hamcrest
- openjfx23 (javaPackages.openjfx23)
- jextract-21
- json2cdn
- key
- keyboard-layout-editor
- keyguard
- kotlin-language-server
- libeufin
- mindustry
- mindustry-server
- mindustry-wayland
- moneydance
- mucommander
- nextflow
- nf-test
- openjfx24
- pdfchain
- pdftk
- pdftowrite
- pdftowrite.dist
- pkl
- quake-injector
- rat-king-adventure
- rkpd2
- shattered-pixel-dungeon
- shorter-pixel-dungeon
- signaturepdf
- slimevr
- slimevr-server
- sparrow
- sparrow-unwrapped
- stirling-pdf
- summoning-pixel-dungeon
- tests.pkgs-lib
- tower-pixel-dungeon
- velocity

---

Error logs: `x86_64-linux`

animeko
<pre>    libgtk-3.so.0 -> found: /nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/lib
    libgio-2.0.so.0 -> found: /nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib
setting RPATH to: /nix/store/ldn53xpxivf489d7z673c95fkihs5l8r-fontconfig-2.16.0-lib/lib:/nix/store/dfrcqkg433x11sx4r27qy8pv0dcq9x2g-cups-2.4.11-lib/lib:/nix/store/argsq168sn1bzp81indp4hijx0zmlm7n-libXinerama-1.1.5/lib:/nix/store/0jiignrsjnmzagq2mjd0mjqmjrm2r0rg-libXrandr-1.5.4/lib:/nix/store/rrnlyc5y7gd5b0f91a89vbw1flhnlm73-file-5.46/lib:/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/lib:/nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib
auto-patchelf: 14 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libtheoraenc.so.1 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
error: auto-patchelf could not satisfy dependency libtheoradec.so.1 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libx265.so.199 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libx265_plugin.so
warn: auto-patchelf ignoring missing libFLAC.so.12 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libflac_plugin.so
warn: auto-patchelf ignoring missing liba52-0.7.4.so wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/liba52_plugin.so
warn: auto-patchelf ignoring missing libdca.so.0 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libdca_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/access_output/libaccess_output_srt_plugin.so
warn: auto-patchelf ignoring missing libspatialaudio.so.0 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/audio_filter/libspatialaudio_plugin.so
warn: auto-patchelf ignoring missing liblua5.2.so.0 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/lua/liblua_plugin.so
warn: auto-patchelf ignoring missing libmpcdec.so.6 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/demux/libmpc_plugin.so
warn: auto-patchelf ignoring missing libsidplay2.so.1 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libresid-builder.so.0 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/access/libaccess_srt_plugin.so
warn: auto-patchelf ignoring missing libdc1394.so.25 wanted by /nix/store/06p5sydcjbqcj4slpcvv25dx56243y8f-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/access/libdc1394_plugin.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>
