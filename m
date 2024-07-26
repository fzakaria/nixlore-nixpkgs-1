From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Fri, 26 Jul 2024 21:59:03 +0000
Message-ID: <312381.r2202800784@nixpkgs.nixlore.dev>
In-Reply-To: <312381@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#pullrequestreview-2202800784
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for tackling this. I know building IfcOpenShell is not easy.

`nixpkgs-review pr 312381` also displayed "nothing to build for me" but dropped me inside a shell where I could build the derivation with `nix build ./nixpkgs#python3.pkgs.ifcopenshell`.

The executables (`IfcConvert`, `IfcGeomServer` and `svgfill`) seem to work or at least don't crash unexpectedly when provided no real input. I no longer work with IFC so I have no way to test with real data. This is also way I would like to step down as maintainer. Do you want to take over, @autra?

I'm a bit confused about the versioning. The fetched code seems to be from v0.7.10 but you reference a v0.8.0 Makefile in the comments (which is probably OK as it builds and the executables seem to run). The built `IfcConvert` also reports itself as `0.8.0`. What is going on here?

Otherwise lgtm

Reviewed-by: fehnomenal <fehnomenal@users.noreply.github.com>
