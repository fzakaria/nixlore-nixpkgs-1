From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ant: 1.10.11 -> 1.10.15, add update script
Date: Tue, 05 Nov 2024 03:51:39 +0000
Message-ID: <353301.c2456175054@nixpkgs.nixlore.dev>
In-Reply-To: <353301@nixpkgs.nixlore.dev>
References: <353301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353301#issuecomment-2456175054
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages were failing before this PR:
* [hap-py](https://hydra.nixos.org/build/276695333)
* [xtreemfs](https://hydra.nixos.org/build/276807334)
* [t-rex](https://hydra.nixos.org/build/276727249)
* python3Packages...
    * [morecantile](https://hydra.nixos.org/build/276845779) (depends on broken rasterio)
    * [osmnx](https://hydra.nixos.org/build/276908008) (rasterio)
    * [python-mapnik](https://hydra.nixos.org/build/277145787)
    * [rasterio](https://hydra.nixos.org/build/276880377)
    * [rio-tiler](https://hydra.nixos.org/build/276895214) (rasterio (I'm starting to see a pattern...))
    * [rioxarray](https://hydra.nixos.org/build/276836737) (io of the raster (rasterio))

Currently building `python312Packages.textnets` locally to determine why it failed.
