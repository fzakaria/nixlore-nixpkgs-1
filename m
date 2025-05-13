From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-phonenumber-field: 8.0.0 -> 8.1.0
Date: Tue, 13 May 2025 23:43:12 +0000
Message-ID: <406878.rc2087776396@nixpkgs.nixlore.dev>
In-Reply-To: <406878.patch.05acf5888940@nixpkgs.nixlore.dev>
References: <406878@nixpkgs.nixlore.dev> <406878.patch.05acf5888940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406878#discussion_r2087776396
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-phonenumber-field";
> -  version = "8.0.0";
> +  version = "8.1.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
