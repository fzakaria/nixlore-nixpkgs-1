From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Sun, 15 Sep 2024 06:48:11 +0000
Message-ID: <331750.rc1759977855@nixpkgs.nixlore.dev>
In-Reply-To: <331750.patch.4b9f89c0d1ed@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.patch.4b9f89c0d1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1759977855
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    django-guardian
> +    django-mptt
> +    django-polymorphic
> +    factory-boy
> +    pillow
> +    psycopg2
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
