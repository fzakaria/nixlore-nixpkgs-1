From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tle: init at 1.4.0
Date: Fri, 07 Mar 2025 12:03:25 +0000
Message-ID: <387868.rc1984946876@nixpkgs.nixlore.dev>
In-Reply-To: <387868.rc1984888570@nixpkgs.nixlore.dev>
References: <387868@nixpkgs.nixlore.dev> <387868.rc1984888570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387868#discussion_r1984946876
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1188,6 +1188,7 @@ mapAliases {
>    pg_hll = postgresqlPackages.pg_hll;
>    pg_repack = postgresqlPackages.pg_repack;
>    pg_similarity = postgresqlPackages.pg_similarity;
> +  pg_tle = postgresqlPackages.pg_tle;

Yeah, let's not add more of this. I will need to think about this, but maybe we'd want to rather remove the others going forward.
