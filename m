From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-power-menu: use finalAttrs pattern
Date: Sat, 22 Feb 2025 22:12:22 +0000
Message-ID: <384205.rc1966612611@nixpkgs.nixlore.dev>
In-Reply-To: <384205.rc1966606814@nixpkgs.nixlore.dev>
References: <384205@nixpkgs.nixlore.dev> <384205.rc1966606814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384205#discussion_r1966612611
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wofi-power-menu/package.nix b/pkgs/by-name/wo/wofi-power-menu/package.nix
> @@ -38,9 +38,9 @@ rustPlatform.buildRustPackage rec {
>    meta = {
>      description = "Highly configurable power menu using the wofi launcher power-menu";
>      homepage = "https://github.com/szaffarano/wofi-power-menu";
> -    changelog = "https://github.com/szaffarano/wofi-power-menu/releases/tag/v${version}";
> +    changelog = "https://github.com/szaffarano/wofi-power-menu/releases/tag/${finalAttrs.src.tag}";

Yeah, that makes sense, thanks!
