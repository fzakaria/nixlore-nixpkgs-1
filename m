From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Thu, 09 May 2024 11:57:05 +0000
Message-ID: <302137.c2102523317@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2102523317
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your machine looks OK.

Can you try to build gdal from [geospatial-nix](https://github.com/imincik/geospatial-nix) to see if it fails as well ?

```
nix build github:imincik/geospatial-nix#gdal
```
