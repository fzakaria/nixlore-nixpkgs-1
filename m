From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-modeltranslation: init at 0.18.11
Date: Tue, 26 Dec 2023 21:26:07 +0000
Message-ID: <276342.rc1436619306@nixpkgs.nixlore.dev>
In-Reply-To: <276342.patch.c3f21e3dd6db@nixpkgs.nixlore.dev>
References: <276342@nixpkgs.nixlore.dev> <276342.patch.c3f21e3dd6db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276342#discussion_r1436619306
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-modeltranslation/default.nix b/pkgs/development/python-modules/django-modeltranslation/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pytestCheckHook
> +, pytest-cov
> +, pytest-django
> +, parameterized
> +}:
> +let
> +  # 0.18.12 was yanked from PyPI:
> +  # <https://pypi.org/project/django-modeltranslation/0.18.12/>

```suggestion
  # 0.18.12 was yanked from PyPI, it refers to this issue:
  # https://github.com/deschler/django-modeltranslation/issues/701
```
