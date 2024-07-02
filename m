From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add natsukium to python stuff
Date: Tue, 02 Jul 2024 19:48:38 +0000
Message-ID: <324095.rc1663078532@nixpkgs.nixlore.dev>
In-Reply-To: <324095.patch.f5d926d4a798@nixpkgs.nixlore.dev>
References: <324095@nixpkgs.nixlore.dev> <324095.patch.f5d926d4a798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324095#discussion_r1663078532
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -129,8 +129,11 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius
> [...]
>  
>  # Python-related code and docs
> -/doc/languages-frameworks/python.section.md                 @mweinelt
> -/pkgs/development/interpreters/python/hooks
> +/doc/languages-frameworks/python.section.md   @mweinelt @natsukium
> +/maintainers/scripts/update-python-libraries            @natsukium
> +/pkgs/development/interpreters/python                   @natsukium
> +/pkgs/top-level/python-packages.nix                     @natsukium

I will caution against this. It will produce a huge amount of notifications.
