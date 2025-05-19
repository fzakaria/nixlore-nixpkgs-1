From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Mon, 19 May 2025 20:35:28 +0000
Message-ID: <404027.rc2096450053@nixpkgs.nixlore.dev>
In-Reply-To: <404027.rc2094104412@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.rc2094104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2096450053
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,130 @@
> [...]
> +    perl
> +    pgWithExtensions
> +    python3
> +    python3Packages.build
> +    readline
> +    sqlite
> +    zlib
> +  ];

done
