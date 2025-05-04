From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 22:08:49 +0000
Message-ID: <404027.rc2072725446@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072725446
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -79,14 +79,9 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
>       "-DPG_CONFIG=${postgresql.pg_config}/bin/pg_config"
> -     "-DPG_CTL=${postgresql}/bin/pg_ctl"
> -     "-DPSQL=${postgresql}/bin/psql"
> -     "-DCREATEDB=${postgresql}/bin/createdb"
> -     "-DINITDB=${postgresql}/bin/initdb"
>       "-DPostgreSQL_LIBRARY_DIRS=${postgresql}/lib"
>       "-DPostgreSQL_EXTENSION_DIR=${extensions}/share/postgresql/extension"
>       "-DPostgreSQL_SERVER_INCLUDE_DIRS=${lib.getDev postgresql}/include"

Some goes to the above Postges-related flags – unless pg_config is pointing somewhere incorrectly
