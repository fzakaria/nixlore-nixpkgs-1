From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Sat, 02 Nov 2024 21:24:00 +0000
Message-ID: <348223.rc1826843996@nixpkgs.nixlore.dev>
In-Reply-To: <348223.patch.993b24e1a106@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev> <348223.patch.993b24e1a106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#discussion_r1826843996
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -32,16 +51,18 @@ stdenv.mkDerivation rec {
> [...]
> +  };
>  
>    meta = with lib; {
>      description = "Scales PostgreSQL for time-series data via automatic partitioning across time and space";
>      homepage = "https://www.timescale.com/";
>      changelog = "https://github.com/timescale/timescaledb/blob/${version}/CHANGELOG.md";
> -    maintainers = [ ];
> +    maintainers = [ maintainers.kirillrdy ];

:heart:
