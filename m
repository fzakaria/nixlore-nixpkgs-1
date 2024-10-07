From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.7.9 -> 2.8.1
Date: Mon, 07 Oct 2024 18:11:16 +0000
Message-ID: <347113.rc1790670836@nixpkgs.nixlore.dev>
In-Reply-To: <347113.rc1790592295@nixpkgs.nixlore.dev>
References: <347113@nixpkgs.nixlore.dev> <347113.rc1790592295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347113#discussion_r1790670836
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -15,13 +15,14 @@
> [...]
> +  version = "2.8.1";
>  
>    # Hash used by ../../../build-support/php/pkgs/composer-phar.nix to
>    # use together with the version from this package to keep the
>    # bootstrap phar file up-to-date together with the end user composer
>    # package.
> -  passthru.pharHash = "sha256-tt5eZcGZ2AuhGJf74TZOBj6FjUg/aoGhdsTWDysdY0c=";
> +  # passthru.pharHash = "sha256-5UcbEx1d5jEz73mTFTacifl6ykxm6yQw3wvkJQtINHs=";

@drupol Oops, I missed that, thanks.  Fixed.
