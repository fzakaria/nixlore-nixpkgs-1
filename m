From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-admin-sortable2: 2.2.1 -> 2.2.2
Date: Thu, 08 Aug 2024 16:12:54 +0000
Message-ID: <333248.rc1709853110@nixpkgs.nixlore.dev>
In-Reply-To: <333248.patch.152b0f10beaa@nixpkgs.nixlore.dev>
References: <333248@nixpkgs.nixlore.dev> <333248.patch.152b0f10beaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333248#discussion_r1709853110
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
> @@ -8,15 +8,15 @@
>  
>  buildPythonPackage rec {
>    pname = "django-admin-sortable2";
> -  version = "2.2.1";
> +  version = "2.2.2";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `build-system = [ setuptools ]`
