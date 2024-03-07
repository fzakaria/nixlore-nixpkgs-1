From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 23:21:04 +0000
Message-ID: <281192.rc1516969980@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1516968403@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1516968403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1516969980
X-GitHub-Login: diogotcorreia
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

Done, thanks for noticing!
