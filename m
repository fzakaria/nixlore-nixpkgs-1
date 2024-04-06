From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rasterio: don't propagate setuptools
Date: Sat, 06 Apr 2024 18:17:45 +0000
Message-ID: <302154.c2041158009@nixpkgs.nixlore.dev>
In-Reply-To: <302154@nixpkgs.nixlore.dev>
References: <302154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302154#issuecomment-2041158009
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 302154` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist

  4 packages built:

- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
