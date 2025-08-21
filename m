From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Thu, 21 Aug 2025 20:46:36 +0000
Message-ID: <417815.c3212024479@nixpkgs.nixlore.dev>
In-Reply-To: <417815@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#issuecomment-3212024479
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417815`
Commit: `01fc72b3566368a219470f4ac0b456216cf5ba29`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- fcitx5-openbangla-keyboard

  :white_check_mark: 26 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-gtk
- fcitx5-gtk.dev
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-mozc
- fcitx5-mozc-ut
- fcitx5-rime
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- libime
- libsForQt5.fcitx5-qt (plasma5Packages.fcitx5-qt)
- mlterm
- mlterm-wayland

---

Error logs: `x86_64-linux`

fcitx5-openbangla-keyboard
<pre>[ 63%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/SingleInstance.cpp.o
[ 66%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/AvroPhonetic.cpp.o
[ 70%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/TopBar.cpp.o
[ 73%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/AboutDialog.cpp.o
[ 76%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/AboutFile.cpp.o
[ 80%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/LayoutViewer.cpp.o
[ 83%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/SettingsDialog.cpp.o
/build/source/src/frontend/LayoutViewer.cpp: In member function 'QByteArray LayoutViewer::decodeAndDecompress(QByteArray&)':
/build/source/src/frontend/LayoutViewer.cpp:114:52: warning: 'long long unsigned int ZSTD_getDecompressedSize(const void*, size_t)' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  114 |   unsigned long long cap = ZSTD_getDecompressedSize(decoded.data(), decoded.size());
      |                            ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/src/frontend/LayoutViewer.cpp:21:
/nix/store/6rdhi9vyk3h67nhkwl0n7q0b6hl3xiza-zstd-1.5.7-dev/include/zstd.h:214:32: note: declared here
  214 | ZSTDLIB_API unsigned long long ZSTD_getDecompressedSize(const void* src, size_t srcSize);
      |                                ^~~~~~~~~~~~~~~~~~~~~~~~
[ 86%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/AutoCorrectDialog.cpp.o
[ 90%] Building CXX object src/frontend/CMakeFiles/openbangla-gui.dir/openbangla-gui_autogen/EWIEGA46WW/qrc_images.cpp.o
[ 93%] Linking CXX executable openbangla-gui
[ 96%] Built target openbangla-gui
make: *** [Makefile:156: all] Error 2</pre>
