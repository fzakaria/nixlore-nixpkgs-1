From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fctix5 packages and module update
Date: Sun, 27 Jul 2025 09:13:24 +0000
Message-ID: <417815.c3124252653@nixpkgs.nixlore.dev>
In-Reply-To: <417815@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815#issuecomment-3124252653
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417815`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16549105818

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- fcitx5-openbangla-keyboard
- libsForQt5.fcitx5-chinese-addons (plasma5Packages.fcitx5-chinese-addons)
- libsForQt5.fcitx5-configtool (plasma5Packages.fcitx5-configtool)
- libsForQt5.fcitx5-skk-qt (plasma5Packages.fcitx5-skk-qt)
- libsForQt5.fcitx5-unikey (plasma5Packages.fcitx5-unikey)
- libsForQt5.fcitx5-with-addons (plasma5Packages.fcitx5-with-addons)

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
<pre>      |           ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp:366:48: error: 'StandardPath' has not been declared
  366 |           StandardPath::global().userDirectory(StandardPath::Type::Data),
      |                                                ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp: In member function 'virtual void fcitx::OpenBanglaEngine::reloadConfig()':
/build/source/src/engine/fcitx/openbangla.cpp:453:15: error: 'StandardPath' has not been declared
  453 |   auto path = StandardPath::global().locate(StandardPath::Type::Config,
      |               ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp:453:45: error: 'StandardPath' has not been declared
  453 |   auto path = StandardPath::global().locate(StandardPath::Type::Config,
      |                                             ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp:464:21: error: 'StandardPath' has not been declared
  464 |   auto configFile = StandardPath::global().open(
      |                     ^~~~~~~~~~~~
/build/source/src/engine/fcitx/openbangla.cpp:465:7: error: 'StandardPath' has not been declared
  465 |       StandardPath::Type::Config, "OpenBangla/Keyboard.conf", O_RDONLY);
      |       ^~~~~~~~~~~~
make[2]: *** [src/engine/fcitx/CMakeFiles/openbangla.dir/build.make:79: src/engine/fcitx/CMakeFiles/openbangla.dir/openbangla.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:342: src/engine/fcitx/CMakeFiles/openbangla.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

libsForQt5.fcitx5-chinese-addons
<pre>-- Found PkgConfig: /nix/store/7vrzhnby95407cbbahn3fj3y98qifgby-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found Gettext: /nix/store/m705ap2d06cz67bl8xssz33rl9axy3pm-gettext-0.25.1/bin/msgmerge (found version "0.25.1")
-- Found OpenCC: /nix/store/3lfr1v3kc3l6393g8b2lm2848ly1przz-opencc-1.1.9/lib/libopencc.so (found suitable version "1.1.9", minimum required is "1.0.1")
CMake Error at CMakeLists.txt:44 (find_package):
  By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt6", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt6" with any of
  the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

libsForQt5.fcitx5-configtool
<pre>-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/67x7pknz0qa2j16x02idf0x98lpcspah-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:21 (find_package):
  Could not find a package configuration file provided by "Qt6" (requested
  version 6.4.0) with any of the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

libsForQt5.fcitx5-skk-qt
<pre>to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Found LibSKK: /nix/store/xk2jkvbp7cv1w1hz5xlc5iaqf2xnn9cl-libskk-1.0.5/lib/libskk.so
CMake Error at CMakeLists.txt:30 (find_package):
  By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt6", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt6" with any of
  the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

libsForQt5.fcitx5-unikey
<pre>-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/7vrzhnby95407cbbahn3fj3y98qifgby-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found Gettext: /nix/store/m705ap2d06cz67bl8xssz33rl9axy3pm-gettext-0.25.1/bin/msgmerge (found version "0.25.1")
CMake Error at CMakeLists.txt:31 (find_package):
  By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt6", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt6" with any of
  the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- libsForQt5.fcitx5-chinese-addons (plasma5Packages.fcitx5-chinese-addons)
- libsForQt5.fcitx5-configtool (plasma5Packages.fcitx5-configtool)
- libsForQt5.fcitx5-skk-qt (plasma5Packages.fcitx5-skk-qt)
- libsForQt5.fcitx5-unikey (plasma5Packages.fcitx5-unikey)
- libsForQt5.fcitx5-with-addons (plasma5Packages.fcitx5-with-addons)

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

Error logs: `aarch64-linux`

libsForQt5.fcitx5-chinese-addons
<pre>-- Found PkgConfig: /nix/store/vn90s8p77jf7iwaq1m81lqha8cs2wpk5-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found Gettext: /nix/store/j5ci02156h426pbvzx2azwbl20az05l5-gettext-0.25.1/bin/msgmerge (found version "0.25.1")
-- Found OpenCC: /nix/store/4rkciwkj1cndfsyfg3ik1q19z1llxvrj-opencc-1.1.9/lib/libopencc.so (found suitable version "1.1.9", minimum required is "1.0.1")
CMake Error at CMakeLists.txt:44 (find_package):
  By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt6", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt6" with any of
  the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

libsForQt5.fcitx5-configtool
<pre>-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/0r34311s7lka3iisjvhdaqpblqyk6g9f-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:21 (find_package):
  Could not find a package configuration file provided by "Qt6" (requested
  version 6.4.0) with any of the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

libsForQt5.fcitx5-skk-qt
<pre>to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Found LibSKK: /nix/store/sildx9wivaackdazvvaalsra33vgxqyb-libskk-1.0.5/lib/libskk.so
CMake Error at CMakeLists.txt:30 (find_package):
  By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt6", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt6" with any of
  the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>

libsForQt5.fcitx5-unikey
<pre>-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/vn90s8p77jf7iwaq1m81lqha8cs2wpk5-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found Gettext: /nix/store/j5ci02156h426pbvzx2azwbl20az05l5-gettext-0.25.1/bin/msgmerge (found version "0.25.1")
CMake Error at CMakeLists.txt:31 (find_package):
  By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt6", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt6" with any of
  the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.

-- Configuring incomplete, errors occurred!</pre>
