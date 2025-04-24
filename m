From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Thu, 24 Apr 2025 11:50:15 +0000
Message-ID: <400351.rc2058200275@nixpkgs.nixlore.dev>
In-Reply-To: <400351.patch.14386224a137@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.patch.14386224a137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2058200275
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -137,6 +137,14 @@ let
>        '';
>      };
>  
> +    allowVariants = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        Whether to expose the nixpkgs variants.

I think this deserves an explanation what "variants" are.
