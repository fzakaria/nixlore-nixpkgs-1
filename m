From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkate: 0.4.1 -> 0.4.3
Date: Mon, 02 Jun 2025 22:57:22 +0000
Message-ID: <407531.c2932801645@nixpkgs.nixlore.dev>
In-Reply-To: <407531@nixpkgs.nixlore.dev>
References: <407531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407531#issuecomment-2932801645
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407531`
Commit: `21e7164d77ec2e5c9913159a94eac7b797e4f024`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- emulationstation
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-rgb-levels-filter

  :x: 3 packages failed to build:

- animeko
- castero
- castero.dist

  :white_check_mark: 89 packages built:

- anilibria-winmaclinux
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- ctune
- deepin.deepin-music
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- icecast
- kaffeine
- kdePackages.elisa
- kdePackages.elisa.debug
- kdePackages.elisa.dev
- kdePackages.elisa.devtools
- kdePackages.kasts
- kdePackages.kasts.debug
- kdePackages.kasts.dev
- kdePackages.kasts.devtools
- kdePackages.phonon-vlc
- kdePackages.phonon-vlc.debug
- kdePackages.phonon-vlc.dev
- kdePackages.phonon-vlc.devtools
- kphotoalbum
- libkate
- libsForQt5.elisa (plasma5Packages.elisa)
- libsForQt5.elisa.dev (plasma5Packages.elisa.dev)
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libtiger
- libvlc
- libvlcpp
- megaglest
- minitube
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-webkitgtk
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug
- pipeworld-wrapped
- prio-wrapped
- pympress
- pympress.dist
- python312Packages.python-vlc
- python312Packages.python-vlc.dist
- python313Packages.python-vlc
- python313Packages.python-vlc.dist
- reaper
- vlc
- vlc-bittorrent
- xarcan

---

Error logs: `x86_64-linux`

animeko
<pre>    libgtk-3.so.0 -> found: /nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/lib
    libgio-2.0.so.0 -> found: /nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib
setting RPATH to: /nix/store/ldn53xpxivf489d7z673c95fkihs5l8r-fontconfig-2.16.0-lib/lib:/nix/store/dfrcqkg433x11sx4r27qy8pv0dcq9x2g-cups-2.4.11-lib/lib:/nix/store/argsq168sn1bzp81indp4hijx0zmlm7n-libXinerama-1.1.5/lib:/nix/store/0jiignrsjnmzagq2mjd0mjqmjrm2r0rg-libXrandr-1.5.4/lib:/nix/store/rrnlyc5y7gd5b0f91a89vbw1flhnlm73-file-5.46/lib:/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/lib:/nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib
auto-patchelf: 14 dependencies could not be satisfied
warn: auto-patchelf ignoring missing libmpcdec.so.6 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/demux/libmpc_plugin.so
warn: auto-patchelf ignoring missing libsidplay2.so.1 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libresid-builder.so.0 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/access_output/libaccess_output_srt_plugin.so
error: auto-patchelf could not satisfy dependency libtheoraenc.so.1 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
error: auto-patchelf could not satisfy dependency libtheoradec.so.1 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libdca.so.0 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libdca_plugin.so
warn: auto-patchelf ignoring missing libFLAC.so.12 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libflac_plugin.so
warn: auto-patchelf ignoring missing libx265.so.199 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/libx265_plugin.so
warn: auto-patchelf ignoring missing liba52-0.7.4.so wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/codec/liba52_plugin.so
warn: auto-patchelf ignoring missing liblua5.2.so.0 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/lua/liblua_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/access/libaccess_srt_plugin.so
warn: auto-patchelf ignoring missing libdc1394.so.25 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/access/libdc1394_plugin.so
warn: auto-patchelf ignoring missing libspatialaudio.so.0 wanted by /nix/store/d4d5xajrc9n9npkbwfl9h76lchddcw25-animeko-4.10.1/lib/app/resources/lib/vlc/plugins/audio_filter/libspatialaudio_plugin.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

castero
<pre>  File "/nix/store/xzczngigz8y42iiwmiy4ngmq5qzirnxy-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/xzczngigz8y42iiwmiy4ngmq5qzirnxy-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/flh9b1l4y7zmmrik73gcmksvp7win5q2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/xzczngigz8y42iiwmiy4ngmq5qzirnxy-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/xzczngigz8y42iiwmiy4ngmq5qzirnxy-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/xzczngigz8y42iiwmiy4ngmq5qzirnxy-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/flh9b1l4y7zmmrik73gcmksvp7win5q2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/flh9b1l4y7zmmrik73gcmksvp7win5q2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/flh9b1l4y7zmmrik73gcmksvp7win5q2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/xzczngigz8y42iiwmiy4ngmq5qzirnxy-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/xzczngigz8y42iiwmiy4ngmq5qzirnxy-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/xzczngigz8y42iiwmiy4ngmq5qzirnxy-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/flh9b1l4y7zmmrik73gcmksvp7win5q2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/flh9b1l4y7zmmrik73gcmksvp7win5q2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/flh9b1l4y7zmmrik73gcmksvp7win5q2-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 17)
/nix/store/cfw9aynxyv7s5qq35g8zqw1m34z2zfgl-pytest-check-hook/nix-support/setup-hook: line 23:   305 Segmentation fault      (core dumped) /nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12 "${flagsArray[@]}"</pre>
