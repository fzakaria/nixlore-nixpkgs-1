From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add natsukium to python stuff
Date: Wed, 03 Jul 2024 13:39:06 +0000
Message-ID: <324095.rc1664212117@nixpkgs.nixlore.dev>
In-Reply-To: <324095.rc1663078532@nixpkgs.nixlore.dev>
References: <324095@nixpkgs.nixlore.dev> <324095.rc1663078532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324095#discussion_r1664212117
X-GitHub-Login: natsukium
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

`pkgs/top-level/python-packages.nix` has been edited 179 times in the last six months.
Sometimes I will get 4 or 5 notifications a day, but I think that's probably fine, even considering that there are days when I don't have time to work on nixpkgs.

I'll get off the code owner if I feel I can't handle them.
