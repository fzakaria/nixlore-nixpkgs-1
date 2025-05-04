From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 21:20:42 +0000
Message-ID: <404027.rc2072717177@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2072583818@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2072583818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072717177
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,87 @@
> [...]
> +     "-DPSQL=${postgresql}/bin/psql"
> +     "-DCREATEDB=${postgresql}/bin/createdb"
> +     "-DINITDB=${postgresql}/bin/initdb"
> +     "-DPostgreSQL_LIBRARY_DIRS=${postgresql}/lib"
> +     "-DPostgreSQL_EXTENSION_DIR=${postgresql}/share/postgresql/extension"
> +     "-DPostgreSQL_SERVER_INCLUDE_DIRS=${postgresql}/bin"
> +     "-DPython3_EXECUTABLE=${python3}/bin/python3"
> +     "-DPython_EXECUTABLE=${python3}/bin/python3"

In this particular case, it's just used during the build time
