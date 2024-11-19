From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Tue, 19 Nov 2024 20:04:11 +0000
Message-ID: <348223.rc1848990499@nixpkgs.nixlore.dev>
In-Reply-To: <348223.rc1826844832@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev> <348223.rc1826844832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#discussion_r1848990499
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
> @@ -1,20 +1,39 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  postgresql,
> +  openssl,
> +  libkrb5,
> +  nixosTests,
> +  enableUnfree ? true,

done
