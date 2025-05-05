From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Mon, 05 May 2025 01:27:35 +0000
Message-ID: <404027.rc2072769073@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2072769073
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,125 @@
> [...]
> +    readline
> +    zlib
> +    # TODO: just some hacky tests, remove this later
> +    extensions
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

This is handled by https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cm/cmake/setup-hook.sh#L109C31-L109C48
