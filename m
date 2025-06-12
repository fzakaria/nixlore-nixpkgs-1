From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: 4.2.10 -> 5.0.1
Date: Thu, 12 Jun 2025 02:49:42 +0000
Message-ID: <409813.rc2141522496@nixpkgs.nixlore.dev>
In-Reply-To: <409813.patch.29f7024e91bf@nixpkgs.nixlore.dev>
References: <409813@nixpkgs.nixlore.dev> <409813.patch.29f7024e91bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409813#discussion_r2141522496
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-postgres-partition/default.nix b/pkgs/development/python-modules/django-postgres-partition/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pname = "django_postgres_partition";
> +    hash = "sha256-KUrgnfUXWyRerW4dqtVZO9bu5jHYnHcVOIg97w695RU=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    django_5_2

This is a no-go.
