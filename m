From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: 4.2.10 -> 5.0.1
Date: Thu, 12 Jun 2025 02:49:26 +0000
Message-ID: <409813.rc2141522195@nixpkgs.nixlore.dev>
In-Reply-To: <409813.rc2102988963@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev> <409813.rc2102988963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813#discussion_r2141522195
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-postgres-partition/default.nix b/pkgs/development/python-modules/django-postgres-partition/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  dependencies = [
> +    django_5_2
> +    psycopg
> +    python-dateutil
> +  ];
> +
> +  doCheck = false; # pypi version doesn't ship with tests

Please ask upstream to add tags.
Anyway, the git repo also doesn't have tests so this comment needs to be reworded.
