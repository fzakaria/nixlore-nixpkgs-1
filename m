From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: use team
Date: Sat, 02 Nov 2024 14:48:52 +0000
Message-ID: <352905.rc1826582438@nixpkgs.nixlore.dev>
In-Reply-To: <352905.rc1826581990@nixpkgs.nixlore.dev>
References: <352905@nixpkgs.nixlore.dev> <352905.rc1826581990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352905#discussion_r1826582438
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -320,7 +320,7 @@ let
>        description = "Powerful, open source object-relational database system";
>        license     = licenses.postgresql;
>        changelog   = "https://www.postgresql.org/docs/release/${finalAttrs.version}/";
> -      maintainers = with maintainers; [ thoughtpolice danbst globin ivan ma27 wolfgangwalther ];
> +      maintainers = with maintainers; [ globin ivan ] ++ teams.postgres.members;

Done.
