From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: use team
Date: Mon, 04 Nov 2024 19:31:01 +0000
Message-ID: <352905.rc1828272844@nixpkgs.nixlore.dev>
In-Reply-To: <352905.rc1826066338@nixpkgs.nixlore.dev>
References: <352905@nixpkgs.nixlore.dev> <352905.rc1826066338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352905#discussion_r1828272844
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -320,7 +320,7 @@ let
>        description = "Powerful, open source object-relational database system";
>        license     = licenses.postgresql;
>        changelog   = "https://www.postgresql.org/docs/release/${finalAttrs.version}/";
> -      maintainers = with maintainers; [ thoughtpolice danbst globin ivan ma27 wolfgangwalther ];
> +      maintainers = with maintainers; [ danbst globin ivan ] ++ teams.postgres.members;

I still do use postgres-with-nix behind the scenes and even did some commercial work on it last year, but mostly it's just because I'm spread very thin and don't have time to give it singular focus and many of the PRs require much more attention than I have available.

I'm happy to remain on the maintainers list as a point-of-contact for questions though.
