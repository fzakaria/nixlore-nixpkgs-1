From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:04:10 +0000
Message-ID: <386013.rc1976404772@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.a3c502b6c995@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.a3c502b6c995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976404772
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-sql-utils/default.nix b/pkgs/development/python-modules/django-sql-utils/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  dependencies = [
> +    django
> +    sqlparse
> +  ];
> +
> +  pythonImportsCheck = [ "sql_util" ];
> +

This one also has tests (`runtests.py`)
