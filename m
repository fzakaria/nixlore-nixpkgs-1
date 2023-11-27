From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Mon, 27 Nov 2023 15:05:00 +0000
Message-ID: <269686.rc1406299348@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1406299348
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qcustomplot/default.nix b/pkgs/applications/graphics/qcustomplot/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchurl, qt5, gcc, cmake, pkg-config }:
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
