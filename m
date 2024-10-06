From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: work around https://github.com/FreeCAD/FreeCAD/issues/10514
Date: Sun, 06 Oct 2024 00:46:22 +0000
Message-ID: <346740.rc1788781442@nixpkgs.nixlore.dev>
In-Reply-To: <346740.patch.dd53928de81c@nixpkgs.nixlore.dev>
References: <346740@nixpkgs.nixlore.dev> <346740.patch.dd53928de81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346740#discussion_r1788781442
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -131,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
>      ./0002-FreeCad-OndselSolver-pkgconfig.patch
> +    ./freecad-font-issue10514.patch

```suggestion
    ./0003-freecad-font-issue-10514.patch
```
