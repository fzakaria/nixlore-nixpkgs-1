From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add extraCompatPackages
Date: Thu, 07 Mar 2024 19:59:50 +0000
Message-ID: <293564.rc1516749689@nixpkgs.nixlore.dev>
In-Reply-To: <293564.rc1513881886@nixpkgs.nixlore.dev>
References: <293564@nixpkgs.nixlore.dev> <293564.rc1513881886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293564#discussion_r1516749689
X-GitHub-Login: Shawn8901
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

yeah okay that make sense to me then in general, as the module is quite consistent in still using mdDoc, i would like to keep it for the moment and leave it open for a refactoring, if that is okay from your side, otherwise i would remove it from every option to stay consistent.
