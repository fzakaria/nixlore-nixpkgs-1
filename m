From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Tue, 05 Mar 2024 17:34:24 +0000
Message-ID: <287632.rc1513229754@nixpkgs.nixlore.dev>
In-Reply-To: <287632.patch.d10d53042a0c@nixpkgs.nixlore.dev>
References: <287632@nixpkgs.nixlore.dev> <287632.patch.d10d53042a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287632#discussion_r1513229754
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    postgresql
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scalable Vector database plugin for Postgres, written in Rust, specifically designed for LLM";
> +    homepage = "https://github.com/tensorchord/pgvecto.rs";
> +    maintainers = with maintainers; [ esclear ];

@diogotcorreia would you like to be added as a maintainer here?
