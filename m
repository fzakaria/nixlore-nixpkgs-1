From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvncserver: 0.9.14 -> 0.9.15
Date: Wed, 18 Jun 2025 16:07:21 +0000
Message-ID: <417844.c2984861654@nixpkgs.nixlore.dev>
In-Reply-To: <417844@nixpkgs.nixlore.dev>
References: <417844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417844#issuecomment-2984861654
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417844`
Commit: `e7f53ce4317d4e9f712f193985d0ee59feb96527`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- animeko

  :white_check_mark: 30 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- durden-wrapped
- guacamole-server
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krfb
- kdePackages.krfb.debug
- kdePackages.krfb.dev
- kdePackages.krfb.devtools
- kmsvnc
- libsForQt5.krdc (plasma5Packages.krdc)
- libsForQt5.krfb (plasma5Packages.krfb)
- libvncserver
- libvncserver.dev
- multivnc
- pipeworld-wrapped
- prio-wrapped
- remmina
- shoreline
- virt-manager-qt
- x11vnc
- xarcan

---

Error logs: `x86_64-linux`

animeko
<pre>    libvlccore.so.9 -> found: /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib
setting RPATH to: /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib
auto-patchelf: 15 dependencies could not be satisfied
warn: auto-patchelf ignoring missing libdc1394.so.25 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access/libdc1394_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access/libaccess_srt_plugin.so
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/misc/libxml_plugin.so
warn: auto-patchelf ignoring missing liblua5.2.so.0 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/lua/liblua_plugin.so
warn: auto-patchelf ignoring missing libmpcdec.so.6 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libmpc_plugin.so
warn: auto-patchelf ignoring missing libsidplay2.so.1 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libresid-builder.so.0 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access_output/libaccess_output_srt_plugin.so
warn: auto-patchelf ignoring missing libx265.so.199 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libx265_plugin.so
warn: auto-patchelf ignoring missing liba52-0.7.4.so wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/liba52_plugin.so
warn: auto-patchelf ignoring missing libdca.so.0 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libdca_plugin.so
warn: auto-patchelf ignoring missing libtheoraenc.so.1 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libtheoradec.so.1 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libFLAC.so.12 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libflac_plugin.so
warn: auto-patchelf ignoring missing libspatialaudio.so.0 wanted by /nix/store/gc8d30qhy0ilsl7mrni6lsikp0cn6pxy-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/audio_filter/libspatialaudio_plugin.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>
