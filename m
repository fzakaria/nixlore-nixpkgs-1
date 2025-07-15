From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Tue, 15 Jul 2025 20:56:34 +0000
Message-ID: <419026.c3075612436@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3075612436
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419026`

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/16301817650

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- animeko
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)

  :white_check_mark: 21 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.jdk
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

---

Error logs: `x86_64-linux`

animeko
<pre>setting RPATH to: /nix/store/543757pg6b05fhmqk6xcfahah86i9srp-fontconfig-2.16.2-lib/lib:/nix/store/wj5sc0i81fb6hcz802gmsgdsjll79wfc-cups-2.4.12-lib/lib:/nix/store/1ar5dnd5hqiyaxi6whj52vkd2bf0h7n8-libXinerama-1.1.5/lib:/nix/store/yp7hylmnidn1mr91xsdn2dj5glhqmk7a-libXrandr-1.5.4/lib:/nix/store/jiidf8d6nh86j84yb4xb5dqsd4nridg4-file-5.45/lib:/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib:/nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib
auto-patchelf: 16 dependencies could not be satisfied
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access/libaccess_srt_plugin.so
warn: auto-patchelf ignoring missing libdc1394.so.25 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access/libdc1394_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access_output/libaccess_output_srt_plugin.so
warn: auto-patchelf ignoring missing libspatialaudio.so.0 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/audio_filter/libspatialaudio_plugin.so
warn: auto-patchelf ignoring missing liba52-0.7.4.so wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/liba52_plugin.so
warn: auto-patchelf ignoring missing libdca.so.0 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libdca_plugin.so
warn: auto-patchelf ignoring missing libFLAC.so.12 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libflac_plugin.so
warn: auto-patchelf ignoring missing libtheoraenc.so.1 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libtheoradec.so.1 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libx265.so.199 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libx265_plugin.so
warn: auto-patchelf ignoring missing libmpcdec.so.6 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libmpc_plugin.so
warn: auto-patchelf ignoring missing libsidplay2.so.1 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libresid-builder.so.0 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing liblua5.2.so.0 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/lua/liblua_plugin.so
warn: auto-patchelf ignoring missing libxml2.so.2 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/misc/libxml_plugin.so
error: auto-patchelf could not satisfy dependency libXxf86vm.so.1 wanted by /nix/store/azgc5gckh81s3lr2ha18gym5i0cw0fsc-animeko-4.11.1/lib/runtime/lib/libnativewindow_x11.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- jetbrains.idea-community-src
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)

  :white_check_mark: 21 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.jdk
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 17 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-bin)
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 17 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-bin)
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside
