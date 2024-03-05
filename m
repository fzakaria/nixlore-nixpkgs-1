From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mediafile: 0.10.1 -> 0.12.0
Date: Tue, 05 Mar 2024 20:39:22 +0000
Message-ID: <291184.c1979598366@nixpkgs.nixlore.dev>
In-Reply-To: <291184@nixpkgs.nixlore.dev>
References: <291184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291184#issuecomment-1979598366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 291184` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- python312Packages.pyatv: plain log <https://termbin.com/uipo>

  13 packages failed to build and are new build failures:

- beets: plain log <https://termbin.com/d7nz7>
- (beetsPackages.beets: log was empty
- ,beetsPackages.beets-stable): log was empty
- ,beetsPackages.beets.man): log was empty

21 packages built:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beetsPackages.alternatives
- beetsPackages.alternatives.dist
- beetsPackages.beets-minimal
- beetsPackages.beets-minimal.dist
- beetsPackages.beets-minimal.doc
- beetsPackages.beets-minimal.man
- beetsPackages.copyartifacts
- beetsPackages.copyartifacts.dist
- beetsPackages.extrafiles
- beetsPackages.extrafiles.dist
- home-assistant-component-tests.apple_tv
- python311Packages.mediafile
- python311Packages.mediafile.dist
- python311Packages.pyatv
- python311Packages.pyatv.dist
- python312Packages.mediafile
- python312Packages.mediafile.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

beets.dist:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beets.doc:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beets:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beets.man:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beetsPackages.beets-minimal.dist:

got build log for '/nix/store/c669rz6d8f165m974hilhhih7nrsvdda-beets-1.6.0-dist' from 'daemon'
When evaluating attribute ‘beetsPackages.beets-minimal.dist’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beetsPackages.beets-minimal.doc:

got build log for '/nix/store/7388jcjnj9a2m810mqcwq58l9gsk73ly-beets-1.6.0-doc' from 'daemon'
When evaluating attribute ‘beetsPackages.beets-minimal.doc’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beetsPackages.beets-minimal:

got build log for '/nix/store/amv8h824g4lazkpnx8i35jj63gyj842k-beets-1.6.0' from 'daemon'
When evaluating attribute ‘beetsPackages.beets-minimal’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beetsPackages.beets-minimal.man:

got build log for '/nix/store/jpl2q1xkx5vacc19j6arrhdxplwx3qhq-beets-1.6.0-man' from 'daemon'
When evaluating attribute ‘beetsPackages.beets-minimal.man’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beetsPackages.copyartifacts.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

beetsPackages.copyartifacts:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

beetsPackages.extrafiles.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

beetsPackages.extrafiles:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

beets-unstable.dist:

got build log for '/nix/store/1wryl1kr0b2nqrdyvzzcdhb1dxjwss6g-beets-unstable-2023-10-26-dist' from 'daemon'
When evaluating attribute ‘beets-unstable.dist’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beets-unstable.doc:

got build log for '/nix/store/i875890bf3pd59prcl957nhyn4lbgxn8-beets-unstable-2023-10-26-doc' from 'daemon'
When evaluating attribute ‘beets-unstable.doc’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beets-unstable:

got build log for '/nix/store/ji425ck0bjpvf49w2vw5if8m2vd3wm6i-beets-unstable-2023-10-26' from 'daemon'
When evaluating attribute ‘beets-unstable’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
beets-unstable.man:

got build log for '/nix/store/n09gygxqivv26b9m09ifm2926wn1h536-beets-unstable-2023-10-26-man' from 'daemon'
When evaluating attribute ‘beets-unstable.man’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/tools/audio/beets/common.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/audio/beets/common.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
warning: unused-argument
Unused argument: `glibcLocales`.
Near pkgs/tools/audio/beets/common.nix:5:3:
```
  |
5 | , glibcLocales
  |   ^
```
warning: unused-argument
Unused argument: `aacgain`.
Near pkgs/tools/audio/beets/common.nix:15:3:
```
   |
15 | , aacgain
   |   ^
```
warning: unused-argument
Unused argument: `essentia-extractor`.
Near pkgs/tools/audio/beets/common.nix:16:3:
```
   |
16 | , essentia-extractor
   |   ^
```
warning: unused-argument
Unused argument: `ffmpeg`.
Near pkgs/tools/audio/beets/common.nix:17:3:
```
   |
17 | , ffmpeg
   |   ^
```
warning: unused-argument
Unused argument: `flac`.
Near pkgs/tools/audio/beets/common.nix:18:3:
```
   |
18 | , flac
   |   ^
```
warning: unused-argument
Unused argument: `imagemagick`.
Near pkgs/tools/audio/beets/common.nix:19:3:
```
   |
19 | , imagemagick
   |   ^
```
warning: unused-argument
Unused argument: `keyfinder-cli`.
Near pkgs/tools/audio/beets/common.nix:20:3:
```
   |
20 | , keyfinder-cli
   |   ^
```
warning: unused-argument
Unused argument: `mp3gain`.
Near pkgs/tools/audio/beets/common.nix:21:3:
```
   |
21 | , mp3gain
   |   ^
```
warning: unused-argument
Unused argument: `mp3val`.
Near pkgs/tools/audio/beets/common.nix:22:3:
```
   |
22 | , mp3val
   |   ^
```
