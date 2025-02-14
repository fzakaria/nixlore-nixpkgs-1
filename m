From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.django-simple-history: 3.7.0 -> 3.9.0
Date: Fri, 14 Feb 2025 22:59:34 +0000
Message-ID: <381500.rc1956821696@nixpkgs.nixlore.dev>
In-Reply-To: <381500.patch.1bdf22607eff@nixpkgs.nixlore.dev>
References: <381500@nixpkgs.nixlore.dev> <381500.patch.1bdf22607eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381500#discussion_r1956821696
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-simple-history/default.nix b/pkgs/development/python-modules/django-simple-history/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-simple-history";
> -  version = "3.7.0";
> +  version = "3.9.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
