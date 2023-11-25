From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 10.4.1 -> 10.4.2
Date: Sat, 25 Nov 2023 20:16:57 +0000
Message-ID: <269982.rc1405220561@nixpkgs.nixlore.dev>
In-Reply-To: <269982.patch.8a31407d7c55@nixpkgs.nixlore.dev>
References: <269982@nixpkgs.nixlore.dev> <269982.patch.8a31407d7c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269982#discussion_r1405220561
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/phpunit/default.nix b/pkgs/development/tools/misc/phpunit/default.nix
> @@ -2,19 +2,19 @@
> [...]
> +    hash = "sha256-7hgDeg8K+Iuo8Lb8mV5ACQV3BDBotKIZ0/IdlLCXuIc=";
>    };
>  
> -  # TODO: Open a PR against https://github.com/sebastianbergmann/phpunit
> -  # Missing `composer.lock` from the repository.
> +  # Add missing composer.lock
> +  # https://github.com/sebastianbergmann/phpunit/pull/5576
>    composerLock = ./composer.lock;

The file doesn't need to be regenerated ?
