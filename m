From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] python311Packages.pyregion: 2.1.1 -> 2.2.0; fix darwin build
Date: Tue, 28 Nov 2023 04:40:17 +0000
Message-ID: <270511.c1829060847@nixpkgs.nixlore.dev>
In-Reply-To: <270511@nixpkgs.nixlore.dev>
References: <270511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270511#issuecomment-1829060847
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same list of darwin failures as #270042 which will all build once #270027 is merged and backported.

cc @risicle who merged #270042 (thanks!)

Result of `nixpkgs-review pr 270511` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python310Packages.pyregion
- python310Packages.pyregion.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.pyregion
- python311Packages.pyregion.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist

<hr>

Result of `nixpkgs-review pr 270511` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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

  4 packages built:

- python310Packages.pyregion
- python310Packages.pyregion.dist
- python311Packages.pyregion
- python311Packages.pyregion.dist
