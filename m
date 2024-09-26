From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 1.3.11 -> 1.4.0
Date: Thu, 26 Sep 2024 14:12:12 +0000
Message-ID: <344664.c2377097475@nixpkgs.nixlore.dev>
In-Reply-To: <344664@nixpkgs.nixlore.dev>
References: <344664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344664#issuecomment-2377097475
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 344664` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist

  12 packages built:

- python311Packages.morecantile
- python311Packages.morecantile.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist

* rioxarray logs
```
FAILED test/integration/test_integration_merge.py::test_merge__different_crs[True] - AssertionError:
FAILED test/integration/test_integration_merge.py::test_merge__different_crs[False] - AssertionError:
= 2 failed, 451 passed, 17 skipped, 8 deselected, 2 xfailed, 2 xpassed, 392 warnings in 9.97s =
```
