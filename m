From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-types: 0.19.1 -> 0.20.0
Date: Sun, 15 Dec 2024 00:26:47 +0000
Message-ID: <365263.rc1885436630@nixpkgs.nixlore.dev>
In-Reply-To: <365263.patch.b348a66ba79d@nixpkgs.nixlore.dev>
References: <365263@nixpkgs.nixlore.dev> <365263.patch.b348a66ba79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365263#discussion_r1885436630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-types/default.nix b/pkgs/development/python-modules/django-types/default.nix
> @@ -8,13 +8,13 @@
> [...]
>    src = fetchPypi {
>      pname = "django_types";
>      inherit version;
> -    hash = "sha256-WueYhhLPb7w1ewGLvDs6h4tl4EJ1zEbg011mpwja/xI=";
> +    hash = "sha256-TlXSxWFV49addd756x2VqJEwPyrBn8z2/oBW2kKT+uc=";
>    };
>  
>    nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
