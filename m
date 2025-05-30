From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pokemon-colorscripts: init at 2024-10-19-8fab453
Date: Fri, 30 May 2025 21:12:10 +0000
Message-ID: <412473.rc2116667451@nixpkgs.nixlore.dev>
In-Reply-To: <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev> <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473#discussion_r2116667451
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    ./install.sh
> +  '';
> +
> +  meta = with lib; {
> +    description = "Scripts for Pokémon color manipulation";
> +    homepage = "https://gitlab.com/phoneybadger/pokemon-colorscripts";
> +    license = licenses.mit;
> +    maintainers = [ lib.maintainers.viitorags ];

You need to add yourself within the maintainer list over `maintainers/maintainer-list.nix`. Make sure to read https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer for more information
