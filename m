From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Tue, 17 Jun 2025 18:38:23 +0000
Message-ID: <412029.rc2152929775@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2152929775
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -895,4 +895,173 @@ rec {
> [...]
>  
> +  # The KDL document language (https://kdl.dev/)
> +  kdl =
> +    { }:
> +    {
> +
> +      type = (
> +        with lib.types;

Can you drop this `with lib.types;`? Most, if not all of the types are already inherited at the top of the file.
