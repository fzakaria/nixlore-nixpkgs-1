From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add extraCompatPackages
Date: Fri, 08 Mar 2024 11:05:39 +0000
Message-ID: <293564.rc1517576746@nixpkgs.nixlore.dev>
In-Reply-To: <293564.rc1513881886@nixpkgs.nixlore.dev>
References: <293564@nixpkgs.nixlore.dev> <293564.rc1513881886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293564#discussion_r1517576746
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -68,6 +71,23 @@ in {
> [...]
> +      defaultText = literalExpression "[]";
> +      example = literalExpression ''
> +        with pkgs; [
> +          luxtorpeda
> +          proton-ge
> +        ]
> +      '';
> +      description = mdDoc ''

I think keeping it is fine, we can always remove this in another PR.
