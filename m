From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add freecad-wayland to fix native wayland
Date: Sat, 13 Jul 2024 01:41:37 +0000
Message-ID: <270176.rc1676657290@nixpkgs.nixlore.dev>
In-Reply-To: <270176.patch.e25140126319@nixpkgs.nixlore.dev>
References: <270176@nixpkgs.nixlore.dev> <270176.patch.e25140126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270176#discussion_r1676657290
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -54,144 +58,151 @@ let
> [...]
> +
> +        FreeCAD is designed to fit a wide range of uses including product design,
> +        mechanical engineering and architecture. Whether you are a hobbyist, a
> +        programmer, an experienced CAD user, a student or a teacher, you will feel
> +        right at home with FreeCAD.
> +      '';
> +      license = lib.licenses.lgpl2Plus;
> +      maintainers = with lib.maintainers; [viric gebner AndersonTorres];

What formatter are you using?
