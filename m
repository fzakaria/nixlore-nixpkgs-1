From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.ffmpeg-python: 0.2.0 -> 0.2.0-unstable-2022-07-11; patch out future dependency; add patches for FFmpeg 7
Date: Sat, 10 Aug 2024 08:11:28 +0000
Message-ID: <332111.c2280215493@nixpkgs.nixlore.dev>
In-Reply-To: <332111@nixpkgs.nixlore.dev>
References: <332111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332111#issuecomment-2280215493
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 332111` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

18 packages built:

- backgroundremover
- backgroundremover.dist
- ffsubsync
- ffsubsync.dist
- miniplayer
- miniplayer.dist
- python311Packages.ffmpeg-python
- python311Packages.ffmpeg-python.dist
- python311Packages.reolink
- python311Packages.reolink.dist
- python312Packages.ffmpeg-python
- python312Packages.ffmpeg-python.dist
- python312Packages.reolink
- python312Packages.reolink.dist
- r128gain
- r128gain.dist
- ytmdl
- ytmdl.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ffsubsync.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

ffsubsync:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

r128gain.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

r128gain:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.
