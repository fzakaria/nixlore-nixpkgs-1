From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2021.8.0 -> 2021.11.0
Date: Fri, 05 Apr 2024 15:35:50 +0000
Message-ID: <301391.c2040112065@nixpkgs.nixlore.dev>
In-Reply-To: <301391@nixpkgs.nixlore.dev>
References: <301391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301391#issuecomment-2040112065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 301391` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- cctag: plain log <https://termbin.com/484a>
- super-slicer: plain log <https://termbin.com/8h33>

  3 packages failed to build and are new build failures:

- cctag.dev: plain log <https://termbin.com/opxi>
- cctag.lib: plain log <https://termbin.com/9vx7>
- super-slicer.debug: plain log <https://termbin.com/o0bg>

21 packages built:

- bambu-studio
- bambu-studio.debug
- ikos
- mold
- mold-wrapped
- openscad-unstable
- orca-slicer
- orca-slicer.debug
- pdf4qt
- prusa-slicer
- prusa-slicer.debug
- salmon
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer-latest
- super-slicer-latest.debug
- tbb_2021_11
- tbb_2021_11.dev
- ueberzugpp
- universal-android-debloater
- ytfzf

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bambu-studio.debug:

got build log for '/nix/store/ag9vnc0ghcylsmzql2xxqsy3c6zw42j5-bambu-studio-01.09.00.60-debug' from 'daemon'
When evaluating attribute ‘bambu-studio.debug’:
warning: unused-argument
Unused argument: `qhull`.
Near pkgs/applications/misc/bambu-studio/default.nix:39:3:
```
   |
39 | , qhull
   |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/misc/bambu-studio/default.nix:45:3:
```
   |
45 | , fetchpatch
   |   ^
```
orca-slicer.debug:

got build log for '/nix/store/ykcshww40nn9m4pfnrmjs1xqx2bhnrkh-orca-slicer-1.9.1-debug' from 'daemon'
When evaluating attribute ‘orca-slicer.debug’:
warning: unused-argument
Unused argument: `makeDesktopItem`.
Near pkgs/applications/misc/bambu-studio/orca-slicer.nix:1:25:
```
  |
1 | { lib, fetchFromGitHub, makeDesktopItem, bambu-studio }:
  |                         ^
```
orca-slicer:

got build log for '/nix/store/n6f3hvb7p5f8j1j0ljxbbn07x37zk16g-orca-slicer-1.9.1' from 'daemon'
When evaluating attribute ‘orca-slicer’:
warning: unused-argument
Unused argument: `makeDesktopItem`.
Near pkgs/applications/misc/bambu-studio/orca-slicer.nix:1:25:
```
  |
1 | { lib, fetchFromGitHub, makeDesktopItem, bambu-studio }:
  |                         ^
```
super-slicer-latest.debug:

got build log for '/nix/store/1ng6c8zxg4zyycmcambqm8g52q6wqchj-super-slicer-2.4.58.5-debug' from 'daemon'
When evaluating attribute ‘super-slicer-latest.debug’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern list\(APPEND\ wxWidgets_LIBRARIES\ libexpat\) doesn't match anything in file 'src/CMakeLists.txt'
Near pkgs/applications/misc/prusa-slicer/super-slicer.nix:83:
```
   |
83 |       inherit description;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern libexpat doesn't match anything in file 'src/libslic3r/CMakeLists.txt'
Near pkgs/applications/misc/prusa-slicer/super-slicer.nix:83:
```
   |
83 |       inherit description;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

super-slicer-latest:

got build log for '/nix/store/jrykac1aa39fc98yxcxpc3y88fvmkbl3-super-slicer-2.4.58.5' from 'daemon'
When evaluating attribute ‘super-slicer-latest’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern list\(APPEND\ wxWidgets_LIBRARIES\ libexpat\) doesn't match anything in file 'src/CMakeLists.txt'
Near pkgs/applications/misc/prusa-slicer/super-slicer.nix:83:
```
   |
83 |       inherit description;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern libexpat doesn't match anything in file 'src/libslic3r/CMakeLists.txt'
Near pkgs/applications/misc/prusa-slicer/super-slicer.nix:83:
```
   |
83 |       inherit description;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
