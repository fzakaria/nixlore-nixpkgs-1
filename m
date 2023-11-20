From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_inkscape:_1.3_=E2=86=92_1.3.1?=
Date: Mon, 20 Nov 2023 00:49:27 +0000
Message-ID: <268483.rc1398537814@nixpkgs.nixlore.dev>
In-Reply-To: <268483.patch.97a745805508@nixpkgs.nixlore.dev>
References: <268483@nixpkgs.nixlore.dev> <268483.patch.97a745805508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268483#discussion_r1398537814
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
> @@ -37,6 +37,17 @@ stdenv.mkDerivation rec {
>        url = "https://gitlab.com/inkscape/lib2geom/-/commit/23d9393af4bee17aeb66a3c13bdad5dbed982d08.patch";
>        hash = "sha256-LAaGMIXpDI/Wzv5E2LasW1Y2/G4ukhuEzDmFu3AzZOA=";
>      })
> +
> +    # Fix ellipses rendering near page corners.
> +    # https://gitlab.com/inkscape/lib2geom/-/issues/66
> +    (fetchpatch {
> +      url = "https://gitlab.com/inkscape/lib2geom/-/commit/039ce8d4af23a0a2a9d48eb970b321d9795dcc08.patch";

Patch `name = `s would be nice
