From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 23:18:49 +0000
Message-ID: <281192.rc1516968403@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1516968403
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +(buildPgrxExtension.override {
> +  cargo-pgrx = cargo-pgrx_0_11_2;
> +  rustPlatform = rustPlatform';
> +}) rec {
> +  inherit postgresql;
> +
> +  pname = "pgvecto-rs";
> +  version = "0.2.1";

The commit message should be updated to reflect that this is an init at 0.2.1.
