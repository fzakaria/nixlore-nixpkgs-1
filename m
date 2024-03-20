From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: 6.1.0 -> 6.2.0
Date: Wed, 20 Mar 2024 16:45:59 +0000
Message-ID: <270460.rc1532451384@nixpkgs.nixlore.dev>
In-Reply-To: <270460.patch.226958e28416@nixpkgs.nixlore.dev>
References: <270460@nixpkgs.nixlore.dev> <270460.patch.226958e28416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270460#discussion_r1532451384
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofimoji/package.nix b/pkgs/by-name/ro/rofimoji/package.nix
> @@ -1,34 +1,35 @@
> [...]
>  , wl-clipboard
>  , wtype
>  , xdotool
>  , xsel
>  }:
>  
> +let
> +  inherit (python3Packages) buildPythonApplication poetry-core configargparse;

This doesn't help, just use `python3Packages` directly if you're doing this.
