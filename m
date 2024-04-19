From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Fri, 19 Apr 2024 11:36:01 +0000
Message-ID: <305256.rc1572239200@nixpkgs.nixlore.dev>
In-Reply-To: <305256.rc1572213153@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.rc1572213153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1572239200
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -62,24 +64,25 @@ let
> [...]
>          composerNoScripts = previousAttrs.composerNoScripts or true;
>          composerStrictValidation = previousAttrs.composerStrictValidation or true;
>        };
>  
> -      COMPOSER_CACHE_DIR="/dev/null";
> -      COMPOSER_DISABLE_NETWORK="1";
> -      COMPOSER_MIRROR_PATH_REPOS="1";
> +      COMPOSER_CACHE_DIR = "/dev/null";

Fixed too, thanks for this, I've learned something new.
