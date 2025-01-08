From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixi: 0.38.0 -> 0.39.5
Date: Wed, 08 Jan 2025 16:10:25 +0000
Message-ID: <372173.rc1907436406@nixpkgs.nixlore.dev>
In-Reply-To: <372173.patch.3bd3235995df@nixpkgs.nixlore.dev>
References: <372173@nixpkgs.nixlore.dev> <372173.patch.3bd3235995df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372173#discussion_r1907436406
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
> @@ -56,22 +48,30 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  doInstallCheck = true;
> 
>    meta = {
>      description = "Package management made easy";
>      homepage = "https://pixi.sh/";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [
> +      xiaoxiangmoe

Can you put this change in a separate commit `pixi: add xiaoxiangmoe to maintainers` please ?
