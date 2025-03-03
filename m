From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Mon, 03 Mar 2025 23:03:08 +0000
Message-ID: <386013.rc1978362354@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.a3c502b6c995@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.a3c502b6c995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1978362354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-sql-utils/default.nix b/pkgs/development/python-modules/django-sql-utils/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    django
> +    sqlparse
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python runtests.py

Can we use pytestCheckHook with pytest-django and setting the DJANGO_SETTINGS_MODULE env to sql_util.tests.test_sqlite_settings ?
