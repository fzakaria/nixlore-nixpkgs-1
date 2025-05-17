From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Sat, 17 May 2025 11:35:58 +0000
Message-ID: <404027.rc2094101151@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2094101151
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,130 @@
> [...]
> +    "-DDOXYGEN_EXECUTABLE=${doxygen}/bin/doxygen"
> +  ];
> +
> +  enableParallelBuilding = true;
> +  doCheck = false;
> +
> +  # https://github.com/omnigres/omnigres?tab=readme-ov-file#building--using-extensions
> +  preInstall = ''

The comment is redundant, because we already have it below.

```suggestion
  preInstall = ''
```
