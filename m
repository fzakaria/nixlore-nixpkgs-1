From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Mon, 03 Mar 2025 22:58:36 +0000
Message-ID: <386013.rc1978358293@nixpkgs.nixlore.dev>
In-Reply-To: <386013.rc1976404593@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.rc1976404593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1978358293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dj-stripe/default.nix b/pkgs/development/python-modules/dj-stripe/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    stripe
> +  ];
> +
> +  passthru.optional-dependencies = {
> +    mysql = [ mysqlclient ];
> +    postgres = [ psycopg2 ];
> +  };
> +

That's easy to set up.

You probably need `DJANGO_SETTINGS_MODULE=tests.settings` and postgresqlTestHook. See https://github.com/NixOS/nixpkgs/blob/082193eab1f8455c80a2af891d73bb7a7f55f7b6/pkgs/by-name/kh/khoj/package.nix
