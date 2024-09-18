From: "frectonz" <frectonz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-studio: init at 0.1.27
Date: Wed, 18 Sep 2024 00:12:09 +0000
Message-ID: <341807.rc1764232403@nixpkgs.nixlore.dev>
In-Reply-To: <341807.rc1764218968@nixpkgs.nixlore.dev>
References: <341807@nixpkgs.nixlore.dev> <341807.rc1764218968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341807#discussion_r1764232403
X-GitHub-Login: frectonz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sql-studio/package.nix b/pkgs/by-name/sq/sql-studio/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "SQL Database Explorer [SQLite, libSQL, PostgreSQL, MySQL/MariaDB, DuckDB, ClickHouse]";
> +    homepage = "https://github.com/frectonz/sql-studio";
> +    mainProgram = "sql-studio";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.frectonz ];
> +    platforms = lib.platforms.linux;

Oh nice, didn't know this option existed, thanks.
