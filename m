From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 18 Feb 2024 08:31:04 +0000
Message-ID: <281192.rc1493671491@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1452647019@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1452647019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1493671491
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, cargo-pgrx
> +, fetchCrate
> +, openssl
> +, clang
> +}:
> +
> +let
> +  cargo-pgrx_0_11_2 = cargo-pgrx.overrideAttrs (old: rec {

Either way would be acceptable; we don't know how well it'd take newer versions. I'd try to make the original Nixpkgs package work and make it capable of multi-version if push comes to shove but this is fine too.

Either way, add this info as a code comment.
