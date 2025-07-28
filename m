From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Mon, 28 Jul 2025 22:10:14 +0000
Message-ID: <419421.c3130011706@nixpkgs.nixlore.dev>
In-Reply-To: <419421@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#issuecomment-3130011706
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Playing well on Linux. (The widescreen/AA/AF features are so cool)

## `nixpkgs-review` result for [#419421](https://github.com/NixOS/nixpkgs/pull/419421)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419421`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16581300547

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- isle-portable
- isle-portable.lib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- isle-portable
- isle-portable.lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- isle-portable
- isle-portable.lib

---

Error logs: `x86_64-darwin`

isle-portable
<pre>    need to use InstallRequiredSystemLibraries?
    run in install tree instead of build tree?

CMake Error at /nix/store/y50arqd9pz1f3cyr1rafp176wxig8ws5-cmake-3.31.7/share/cmake-3.31/Modules/BundleUtilities.cmake:458 (message):
  otool -l failed: 1

  /nix/store/mil09jgpn50ahxqp69xgqp8cza76wvkk-cctools-binutils-darwin-1010.6/bin/otool:
  error: '/usr/lib/libSystem.B.dylib': No such file or directory

Call Stack (most recent call first):
  /nix/store/y50arqd9pz1f3cyr1rafp176wxig8ws5-cmake-3.31.7/share/cmake-3.31/Modules/BundleUtilities.cmake:527 (get_item_rpaths)
  /nix/store/y50arqd9pz1f3cyr1rafp176wxig8ws5-cmake-3.31.7/share/cmake-3.31/Modules/BundleUtilities.cmake:649 (set_bundle_key_values)
  /nix/store/y50arqd9pz1f3cyr1rafp176wxig8ws5-cmake-3.31.7/share/cmake-3.31/Modules/BundleUtilities.cmake:933 (get_bundle_keys)
  packaging/macos/cmake_install.cmake:64 (fixup_bundle)
  packaging/cmake_install.cmake:42 (include)
  cmake_install.cmake:105 (include)

make: *** [Makefile:120: install] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- isle-portable
- isle-portable.lib

---

Error logs: `aarch64-darwin`

isle-portable
<pre>    need to use InstallRequiredSystemLibraries?
    run in install tree instead of build tree?

CMake Error at /nix/store/77572xb49wl0728hvxsjwxsql1lxm30r-cmake-3.31.7/share/cmake-3.31/Modules/BundleUtilities.cmake:458 (message):
  otool -l failed: 1

  /nix/store/4ydm7j84l7daq88z74ykyxx2d73lwhvh-cctools-binutils-darwin-1010.6/bin/otool:
  error: '/usr/lib/libSystem.B.dylib': No such file or directory

Call Stack (most recent call first):
  /nix/store/77572xb49wl0728hvxsjwxsql1lxm30r-cmake-3.31.7/share/cmake-3.31/Modules/BundleUtilities.cmake:527 (get_item_rpaths)
  /nix/store/77572xb49wl0728hvxsjwxsql1lxm30r-cmake-3.31.7/share/cmake-3.31/Modules/BundleUtilities.cmake:649 (set_bundle_key_values)
  /nix/store/77572xb49wl0728hvxsjwxsql1lxm30r-cmake-3.31.7/share/cmake-3.31/Modules/BundleUtilities.cmake:933 (get_bundle_keys)
  packaging/macos/cmake_install.cmake:64 (fixup_bundle)
  packaging/cmake_install.cmake:42 (include)
  cmake_install.cmake:105 (include)

make: *** [Makefile:120: install] Error 1</pre>
