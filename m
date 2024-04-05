From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.8.4 -> 3.8.5
Date: Fri, 05 Apr 2024 12:50:30 +0000
Message-ID: <301812.c2039725251@nixpkgs.nixlore.dev>
In-Reply-To: <301812@nixpkgs.nixlore.dev>
References: <301812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301812#issuecomment-2039725251
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with `python311Packages.rasterio` is not caused by this GDAL update. It has already started to fail [few days ago](https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.rasterio.x86_64-linux/all)
