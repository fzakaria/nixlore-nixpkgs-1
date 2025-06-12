From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: 4.2.10 -> 5.0.1
Date: Thu, 12 Jun 2025 09:32:07 +0000
Message-ID: <409813.rc2142191142@nixpkgs.nixlore.dev>
In-Reply-To: <409813.rc2102988963@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev> <409813.rc2102988963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813#discussion_r2142191142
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

> Please ask upstream to add tags.

[Done](https://gitlab.com/burke-software/django-postgres-partition/-/issues/5)

> Anyway, the git repo also doesn't have tests so this comment needs to be reworded.

My bad, I must have looked at the original repository (https://github.com/SectorLabs/django-postgres-extra) which does have tests. However there is an [open issue](https://gitlab.com/burke-software/django-postgres-partition/-/issues/4) to add tests to the fork as well.
