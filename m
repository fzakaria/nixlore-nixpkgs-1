From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{astropy-healpix,reproject}: relax numpy deps, fix filterwarnings marker error
Date: Mon, 06 May 2024 20:21:22 +0000
Message-ID: <309523.c2096838808@nixpkgs.nixlore.dev>
In-Reply-To: <309523@nixpkgs.nixlore.dev>
References: <309523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309523#issuecomment-2096838808
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python312Packages.spectral-cube` fails due to distutils and `python312Packages.pvextractor` fails because it depends on `spectral-cube`.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist

  18 packages built:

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
- python312Packages.aplpy
- python312Packages.aplpy.dist
- python312Packages.astropy-healpix
- python312Packages.astropy-healpix.dist
- python312Packages.reproject
- python312Packages.reproject.dist
