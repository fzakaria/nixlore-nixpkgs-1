From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.django-simple-history: 3.5.0 -> 3.6.0
Date: Tue, 28 May 2024 04:31:59 +0000
Message-ID: <315212.rc1616566619@nixpkgs.nixlore.dev>
In-Reply-To: <315212.patch.f857c20cf8f3@nixpkgs.nixlore.dev>
References: <315212@nixpkgs.nixlore.dev> <315212.patch.f857c20cf8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315212#discussion_r1616566619
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-simple-history/default.nix b/pkgs/development/python-modules/django-simple-history/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-simple-history";
> -  version = "3.5.0";
> +  version = "3.6.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
