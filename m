From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 18:43:03 +0000
Message-ID: <305981.rc1578355929@nixpkgs.nixlore.dev>
In-Reply-To: <305981.r2020661705@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.r2020661705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578355929
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,85 @@ rec {
>  
>    };
>  
> +  # Format for defining configuration of some PHP services, that use "config.php" approach.
> +  php = {finalVariable}: let

Can you make a separate PR for this? This also needs documentation [here](https://nixos.org/manual/nixos/stable/#sec-settings-nix-representable) and tests [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/pkgs-lib/tests/formats.nix). Also I'd appreciate a link to a reference of this `config.php` approach.
