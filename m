From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fenics: pin boost186, add patches
Date: Sun, 02 Feb 2025 13:42:55 +0000
Message-ID: <375132.rc1938495513@nixpkgs.nixlore.dev>
In-Reply-To: <375132.patch.b9024d4b3367@nixpkgs.nixlore.dev>
References: <375132@nixpkgs.nixlore.dev> <375132.patch.b9024d4b3367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375132#discussion_r1938495513
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
> @@ -177,6 +184,10 @@ let
>          url = "https://bitbucket.org/fenics-project/dolfin/issues/attachments/1116/fenics-project/dolfin/1602778118.04/1116/0001-Use-__BYTE_ORDER__-instead-of-removed-Boost-endian.h.patch";
>          hash = "sha256-wPaDmPU+jaD3ce3nNEbvM5p8e3zBdLozamLTJ/0ai2c=";
>        })
> +      (fetchpatch {

Can you add a comment about this patch please?
At least, add the `name` parameter.
