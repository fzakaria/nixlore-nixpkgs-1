From: "BenChand" <BenChand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tle: init at 1.4.0
Date: Fri, 07 Mar 2025 12:17:37 +0000
Message-ID: <387868.rc1984963863@nixpkgs.nixlore.dev>
In-Reply-To: <387868.rc1984958219@nixpkgs.nixlore.dev>
References: <387868@nixpkgs.nixlore.dev> <387868.rc1984958219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387868#discussion_r1984963863
X-GitHub-Login: BenChand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_tle.nix b/pkgs/servers/sql/postgresql/ext/pg_tle.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, fetchFromGitHub
> +, postgresql
> +, buildPostgresqlExtension
> +,
> +}:

Ah thanks :)
