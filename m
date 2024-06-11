From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Tue, 11 Jun 2024 18:53:24 +0000
Message-ID: <278982.rc1635343710@nixpkgs.nixlore.dev>
In-Reply-To: <278982.patch.526eb4b3f735@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.patch.526eb4b3f735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1635343710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozilla-django-oidc/default.nix b/pkgs/development/python-modules/mozilla-django-oidc/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    django
> +    josepy
> +    requests
> +    cryptography
> +  ];
> +
> +  meta = {
> +    description = "A django OpenID Connect library";

```suggestion
    description = "Django OpenID Connect library";
```
