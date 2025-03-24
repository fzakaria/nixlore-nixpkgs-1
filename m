From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 24 Mar 2025 22:34:47 +0000
Message-ID: <392710.rc2011015408@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2010403546@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2010403546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2011015408
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      updateScript = nix-update-script { };
> +      tests = nixosTests.postgresql.vectorchord.passthru.override postgresql;
> +    };
> +
> +    meta = {
> +      description = "Scalable, fast, and disk-friendly vector search in Postgres, the successor of pgvecto.rs. ";
> +      homepage = "https://github.com/tensorchord/vectorchord";
> +      license = lib.licenses.agpl3Only; # dual licensed with ELv2

Related: https://github.com/NixOS/nixpkgs/issues/283706
