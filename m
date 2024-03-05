From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.3.1 -> 9.4.0
Date: Tue, 05 Mar 2024 10:45:00 +0000
Message-ID: <293113.c1978469574@nixpkgs.nixlore.dev>
In-Reply-To: <293113@nixpkgs.nixlore.dev>
References: <293113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293113#issuecomment-1978469574
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build `python312Packages.gdal`  and `nix-build -A python311Packages.rasterio` on my machine and both finished successfully. 

```
gh pr checkout 293113
```
```
nix-build -A python312Packages.gdal
nix-build -A python311Packages.rasterio
```
