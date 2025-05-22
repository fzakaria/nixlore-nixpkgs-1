From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: 4.2.10 -> 5.0.1
Date: Thu, 22 May 2025 16:43:07 +0000
Message-ID: <409813.rc2102992614@nixpkgs.nixlore.dev>
In-Reply-To: <409813.rc2102988963@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev> <409813.rc2102988963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813#discussion_r2102992614
X-GitHub-Login: Defelo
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

The git repo doesn't have any tags and I'm not sure which commit was used to publish to pypi
