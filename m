From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Fri, 23 Feb 2024 20:44:52 +0000
Message-ID: <287632.rc1501149013@nixpkgs.nixlore.dev>
In-Reply-To: <287632@nixpkgs.nixlore.dev>
References: <287632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287632#discussion_r1501149013
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvectors/default.nix b/pkgs/servers/sql/postgresql/ext/pgvectors/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scalable Vector database plugin for Postgres, written in Rust, specifically designed for LLM";
> +    homepage = "https://github.com/tensorchord/pgvecto.rs";
> +    maintainers = with maintainers; [ esclear ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = platforms.linux;
```
