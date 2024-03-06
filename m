From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add extraCompatPackages
Date: Wed, 06 Mar 2024 06:08:03 +0000
Message-ID: <293564.rc1513870432@nixpkgs.nixlore.dev>
In-Reply-To: <293564.patch.93a891f0e8e0@nixpkgs.nixlore.dev>
References: <293564@nixpkgs.nixlore.dev> <293564.patch.93a891f0e8e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293564#discussion_r1513870432
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -68,6 +71,23 @@ in {
> [...]
> +    extraCompatPackages = mkOption {
> +      type = with types; listOf package;
> +      default = [ ];
> +      defaultText = literalExpression "[]";
> +      example = literalExpression ''
> +        with pkgs; [
> +          luxtorpeda
> +          proton-ge

Are these two in Nixpkgs? If not, remove them or add a note about that and where to get these.
