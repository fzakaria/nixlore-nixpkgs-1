From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.owslib: disable all online tests using marker
Date: Sat, 25 May 2024 10:58:26 +0000
Message-ID: <314546.c2131212759@nixpkgs.nixlore.dev>
In-Reply-To: <314546@nixpkgs.nixlore.dev>
References: <314546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314546#issuecomment-2131212759
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 314546` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.cartopy
- python311Packages.cartopy.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist

  6 packages built:

- python311Packages.owslib
- python311Packages.owslib.dist
- python312Packages.owslib
- python312Packages.owslib.dist
- qgis
- qgis-ltr
