From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 10:02:59 +0000
Message-ID: <411958.rc2182386267@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2182305981@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2182305981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2182386267
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -631,7 +631,7 @@ in
>              null;
>        in
>        lib.optional (unstableState != null) ''
> -        PostgreSQL ${cfg.package.psqlSchema} is currently ${unstableState},
> +        PostgreSQL ${lib.versions.major cfg.package.version} is currently ${unstableState},

[`2a71eb8` (#411958)](https://github.com/NixOS/nixpkgs/pull/411958/commits/2a71eb8778b4aaa104d2f291887ea97df38ab225)
