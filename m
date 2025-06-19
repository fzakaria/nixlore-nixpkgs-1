From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Thu, 19 Jun 2025 19:30:24 +0000
Message-ID: <392710.rc2157559216@nixpkgs.nixlore.dev>
In-Reply-To: <392710.patch.136519ba0aae@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.patch.136519ba0aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2157559216
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6047,8 +6047,9 @@ with pkgs;
>      cargo-pgrx_0_12_0_alpha_1
>      cargo-pgrx_0_12_5
>      cargo-pgrx_0_12_6
> +    cargo-pgrx_0_14_1
>      ;
> -  cargo-pgrx = cargo-pgrx_0_12_6;
> +  cargo-pgrx = cargo-pgrx_0_14_1;

Seems like this breaks `postgresqlPackages.pgx_ulid`. Probably doesn't support the newest version here and must be pinned, but not sure. And the same for `postgresqlPackages.pgvectorscale`.
