From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Wed, 23 Apr 2025 08:45:22 +0000
Message-ID: <346940.rc2055559697@nixpkgs.nixlore.dev>
In-Reply-To: <346940.rc2032618294@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.rc2032618294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2055559697
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
> @@ -9,7 +9,7 @@ let
>    inherit (lib) types;
>  
>    imageModules = {
> -    amazon = ../../maintainers/scripts/ec2/amazon-image.nix;
> +    amazon = ./amazon.nix;

Ah, you also need `system.build.image` which can just be `config.system.build.amazonImage` or `finalImage here.
