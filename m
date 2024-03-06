From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add extraCompatPackages
Date: Wed, 06 Mar 2024 06:22:46 +0000
Message-ID: <293564.rc1513881886@nixpkgs.nixlore.dev>
In-Reply-To: <293564.patch.93a891f0e8e0@nixpkgs.nixlore.dev>
References: <293564@nixpkgs.nixlore.dev> <293564.patch.93a891f0e8e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293564#discussion_r1513881886
X-GitHub-Login: Atemu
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

I'm not sure this is required anymore but there's tons of instances of this, so I guess it's fine to keep.
