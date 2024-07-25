From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Thu, 25 Jul 2024 00:45:04 +0000
Message-ID: <329591.rc1690627479@nixpkgs.nixlore.dev>
In-Reply-To: <329591.r2198029655@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev> <329591.r2198029655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#discussion_r1690627479
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -64,6 +83,14 @@ in
>          '';
>        };
>  
> +      plugins = lib.mkOption {
> +        type = with lib.types; listOf package;
> +        default = [ ];
> +        description = ''

Where's example?
