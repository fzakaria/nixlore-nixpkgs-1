From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 17:52:16 +0000
Message-ID: <353158.rc1826609446@nixpkgs.nixlore.dev>
In-Reply-To: <353158.patch.0b3eef7441c4@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev> <353158.patch.0b3eef7441c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#discussion_r1826609446
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -951,6 +951,11 @@ mapAliases {
>    timescaledb = postgresqlPackages.timescaledb;
>    tsearch_extras = postgresqlPackages.tsearch_extras;
>  
> +  postgresql_12 = throw "postgresql_12 has been removed since it reached its EOL upstream"; # Added 2024-11-02
> +  postgresql_12_jit = throw "postgresql_12 has been removed since it reached its EOL upstream"; # Added 2024-11-02
> +  postgresql12Packages = throw "postgresql_12 has been removed since it reached its EOL upstream"; # Added 2024-11-02
> +  postgresql12JitPackages = throw "postgresql_12 has been removed since it reached its EOL upstream"; # Added 2024-11-02

Let's make sure to update this next week, before merging.
