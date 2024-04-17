From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rasterio: 1.3.9 -> 1.3.10
Date: Wed, 17 Apr 2024 10:49:01 +0000
Message-ID: <304358.c2060973717@nixpkgs.nixlore.dev>
In-Reply-To: <304358@nixpkgs.nixlore.dev>
References: <304358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304358#issuecomment-2060973717
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux:
```sh
[nix-shell:~/.cache/nixpkgs-review/pr-304358]$ results/python312Packages.rasterio/bin/rio --version
1.3.10

[nix-shell:~/.cache/nixpkgs-review/pr-304358]$ results/python311Packages.rasterio/bin/rio --version
Traceback (most recent call last):
  File "/nix/store/wp97ipbnckw35gbcklxkpl9m33rl8kp8-python3.11-rasterio-1.3.10/bin/.rio-wrapped", line 6, in <module>
    from rasterio.rio.main import main_group
  File "/nix/store/gpnzdi73m7wyn113c4rd9xab6n6x50di-python3.12-rasterio-1.3.10/lib/python3.12/site-packages/rasterio/__init__.py", line 28, in <module>
    from rasterio._version import gdal_version, get_geos_version, get_proj_version
ModuleNotFoundError: No module named 'rasterio._version'
```
Darwin:
```sh
[nix-shell:~/.cache/nixpkgs-review/pr-304358]$ results/python312Packages.rasterio/bin/rio --version
1.3.10

[nix-shell:~/.cache/nixpkgs-review/pr-304358]$ results/python311Packages.rasterio/bin/rio --version
Traceback (most recent call last):
  File "/nix/store/hc8w70ihnp07d5pdxmadjma2ga7hq48c-python3.11-rasterio-1.3.10/bin/.rio-wrapped", line 6, in <module>
    from rasterio.rio.main import main_group
  File "/nix/store/gfjvramxn3lnkq9c8605smcyvyg603k7-python3.12-rasterio-1.3.10/lib/python3.12/site-packages/rasterio/__init__.py", line 28, in <module>
    from rasterio._version import gdal_version, get_geos_version, get_proj_version
ModuleNotFoundError: No module named 'rasterio._version'
```
