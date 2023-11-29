From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] python311Packages.astropy-healpix: upstream patch to fix darwin build
Date: Wed, 29 Nov 2023 10:45:58 +0000
Message-ID: <270883.c1831651118@nixpkgs.nixlore.dev>
In-Reply-To: <270883@nixpkgs.nixlore.dev>
References: <270883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270883#issuecomment-1831651118
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the packages that failed to build depend on pyregion, which will build once pr #270511 is merged.

Result of `nixpkgs-review pr 270883` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist

  8 packages built:

- python310Packages.astropy-healpix
- python310Packages.astropy-healpix.dist
- python310Packages.reproject
- python310Packages.reproject.dist
- python311Packages.astropy-healpix
- python311Packages.astropy-healpix.dist
- python311Packages.reproject
- python311Packages.reproject.dist

<hr>

Result of `nixpkgs-review pr 270883` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages built:

- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.astropy-healpix
- python310Packages.astropy-healpix.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python310Packages.reproject
- python310Packages.reproject.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.astropy-healpix
- python311Packages.astropy-healpix.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.reproject
- python311Packages.reproject.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist
