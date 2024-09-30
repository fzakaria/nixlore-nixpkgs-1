From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 30 Sep 2024 15:44:59 +0000
Message-ID: <344039.rc1781371893@nixpkgs.nixlore.dev>
In-Reply-To: <344039.rc1781275285@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.rc1781275285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1781371893
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +{
> +  stdenv,
> +  postgresql,
> +}:
> +
> +args:
> +(stdenv.mkDerivation args).overrideAttrs (prevAttrs: {

Yes, I asked myself the same thing, but couldn't find anything on it.
