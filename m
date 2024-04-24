From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 19:00:25 +0000
Message-ID: <305981.rc1578376081@nixpkgs.nixlore.dev>
In-Reply-To: <305981.r2020661705@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.r2020661705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578376081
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
> +    phpLib = {
> +      phpFile = x: "<?php\n" + x;

Shouldn't there be a closing tag?
