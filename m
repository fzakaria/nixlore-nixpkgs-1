From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Wed, 02 Jul 2025 12:28:32 +0000
Message-ID: <392710.rc2179927668@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2179891582@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2179891582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2179927668
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  meta = {
> +    description = "Scalable, fast, and disk-friendly vector search in Postgres, the successor of pgvecto.rs";
> +    homepage = "https://github.com/tensorchord/vectorchord";
> +    license = lib.licenses.agpl3Only; # dual licensed with Elastic License v2 (ELv2)
> +    maintainers = with lib.maintainers; [
> +      diogotcorreia
> +    ];
> +  };

@wolfgangwalther FYI, pgvecto-rs does not have platforms and it still builds on hydra, but I'll add anyway
