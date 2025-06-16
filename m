From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Mon, 16 Jun 2025 22:22:31 +0000
Message-ID: <417076.rc2150994393@nixpkgs.nixlore.dev>
In-Reply-To: <417076.rc2149167902@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.rc2149167902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2150994393
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/ip4r.nix b/pkgs/servers/sql/postgresql/ext/ip4r.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postgresqlTestExtension,
> +}:
> +
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "ip4r";
> +  version = "2.4.2";
> +
> +  buildInputs = postgresql.buildInputs;

Oh, oops. I just cribbed this from another extension. Thanks!
