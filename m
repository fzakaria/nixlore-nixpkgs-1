From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sun, 04 May 2025 22:08:04 +0000
Message-ID: <404027.rc2072725356@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2072716858@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2072716858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072725356
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,118 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +     "-DCMAKE_BUILD_TYPE=Release"
> +     "-DPGVER=${postgresql.version}"
> +     "-DNETCAT=${netcat}/bin/nc"
> +     "-DOPENSSL_CONFIGURED=1"
> +     "-DPG_CONFIG=${postgresql.pg_config}/bin/pg_config"

It seems that's case right now, IDK why I was having errors before, keeping only this flag now.
