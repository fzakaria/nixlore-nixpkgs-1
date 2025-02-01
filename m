From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Sat, 01 Feb 2025 09:57:36 +0000
Message-ID: <377938.rc1938243037@nixpkgs.nixlore.dev>
In-Reply-To: <377938.rc1937056263@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev> <377938.rc1937056263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#discussion_r1938243037
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lacanoid";
> +    repo = "pgddl";
> +    tag = finalAttrs.version;
> +    hash = "sha256-W3G6TGtkj+zXXdGZZR0bmZhsLuFJvuGTlDoo8kL8sf0=";
> +  };
> +
> +  buildInputs = [ perl ];

I opened #378482 to do this in `buildPostgresqlExtension` instead.
