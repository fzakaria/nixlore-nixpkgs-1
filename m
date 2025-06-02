From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Freecad: fix cursor.pcf font load crash
Date: Mon, 02 Jun 2025 10:29:29 +0000
Message-ID: <412903.rc2120718517@nixpkgs.nixlore.dev>
In-Reply-To: <412903.patch.f1c4f54fb0b7@nixpkgs.nixlore.dev>
References: <412903@nixpkgs.nixlore.dev> <412903.patch.f1c4f54fb0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412903#discussion_r2120718517
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -152,6 +152,7 @@ freecad-utils.makeCustomizable (
>      patches = [
>        ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
>        ./0002-FreeCad-OndselSolver-pkgconfig.patch
> +      ./0003-FreeCad-fix-font-load-crash.patch

```suggestion

      # https://github.com/FreeCAD/FreeCAD/pull/21710
      ./0003-FreeCad-fix-font-load-crash.patch
```
