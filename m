From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rio-tiler: init at 6.6.1
Date: Tue, 21 May 2024 12:01:41 +0000
Message-ID: <312708.rc1608203885@nixpkgs.nixlore.dev>
In-Reply-To: <312708.patch.05233494a5d6@nixpkgs.nixlore.dev>
References: <312708@nixpkgs.nixlore.dev> <312708.patch.05233494a5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312708#discussion_r1608203885
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystac/default.nix b/pkgs/development/python-modules/pystac/default.nix
> @@ -0,0 +1,54 @@
> +{ lib

I suggest to alphabetically reorder function parameters and visually split them to functions and packages as we have in [other packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/rasterio/default.nix).
