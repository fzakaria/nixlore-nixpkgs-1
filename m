From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 24 Mar 2025 15:24:03 +0000
Message-ID: <392710.rc2010404267@nixpkgs.nixlore.dev>
In-Reply-To: <392710.patch.ab82f5a51158@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.patch.ab82f5a51158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2010404267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    passthru = {
> +      updateScript = nix-update-script { };
> +      tests = nixosTests.postgresql.vectorchord.passthru.override postgresql;
> +    };
> +
> +    meta = {
> +      description = "Scalable, fast, and disk-friendly vector search in Postgres, the successor of pgvecto.rs. ";

```suggestion
      description = "Scalable, fast, and disk-friendly vector search in Postgres, the successor of pgvecto.rs";
```
See contributing guidelines.
