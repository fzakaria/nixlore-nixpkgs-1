From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Tue, 20 May 2025 08:27:23 +0000
Message-ID: <407910.rc2097319418@nixpkgs.nixlore.dev>
In-Reply-To: <407910.r2853203626@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.r2853203626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2097319418
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -64,13 +64,13 @@ in
> [...]
> +    version = "1.0.1";
>  
>      src = fetchFromGitHub {
>        owner = "FreeCAD";
>        repo = "FreeCAD";
>        rev = finalAttrs.version;
> -      hash = "sha256-u7RYSImUMAgKaAQSAGCFha++RufpZ/QuHAirbSFOUCI=";
> +      hash = "sha256-VFTNawXxu2ofjj2Frg4OfVhiMKFywBhm7lZunP85ZEQ=";

An update is nice and all, but this doesn't even build.
The `0003-Gui-take-in-account-module-path-argument.patch` patch fails to apply, you obviously didn't test this at all.
