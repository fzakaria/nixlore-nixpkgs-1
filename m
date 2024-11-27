From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{spacevim,SpaceVim}: point to spacevim; spacevim: 1.8.0 -> 2.3.0
Date: Wed, 27 Nov 2024 16:40:55 +0000
Message-ID: <359304.rc1860975894@nixpkgs.nixlore.dev>
In-Reply-To: <359304.patch.e93754bc37d9@nixpkgs.nixlore.dev>
References: <359304@nixpkgs.nixlore.dev> <359304.patch.e93754bc37d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359304#discussion_r1860975894
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacevim/package.nix b/pkgs/by-name/sp/spacevim/package.nix
> @@ -58,21 +41,42 @@ stdenv.mkDerivation rec {
> [...]
> +      by keeping them from having to think about what packages to install.
>      '';
>      homepage = "https://spacevim.org/";
> -    license = licenses.gpl3Plus;
> -    maintainers = [ maintainers.fzakaria ];
> -    platforms = platforms.all;
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = [ lib.maintainers.perchun ];

Can you make this a separate commit for changing maintainers
