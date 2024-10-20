From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amazon-image: Support UEFI boot on x86
Date: Sun, 20 Oct 2024 15:43:36 +0000
Message-ID: <343939.rc1807875460@nixpkgs.nixlore.dev>
In-Reply-To: <343939.patch.de1995566943@nixpkgs.nixlore.dev>
References: <343939@nixpkgs.nixlore.dev> <343939.patch.de1995566943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343939#discussion_r1807875460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -13,18 +13,20 @@ in {
> [...]
>  
>    options.amazonImage = {
>      name = mkOption {
>        type = types.str;
>        description = "The name of the generated derivation";
> -      default = "nixos-amazon-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}";
> +      default =
> +        "nixos-amazon-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}";

Did you maybe use the old nixfmt to format this?
