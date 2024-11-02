From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: use team
Date: Sat, 02 Nov 2024 14:46:39 +0000
Message-ID: <352905.rc1826581990@nixpkgs.nixlore.dev>
In-Reply-To: <352905.patch.184cda2b9420@nixpkgs.nixlore.dev>
References: <352905@nixpkgs.nixlore.dev> <352905.patch.184cda2b9420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352905#discussion_r1826581990
X-GitHub-Login: wolfgangwalther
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

Should danbst's removal be in a separate commit? Otherwise it might seem accidental later on.
