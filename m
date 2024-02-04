From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.django-maintenance-mode: 0.19.0 -> 0.21.1
Date: Sun, 04 Feb 2024 19:08:09 +0000
Message-ID: <284278.rc1477423258@nixpkgs.nixlore.dev>
In-Reply-To: <284278.patch.f8ef251d8eef@nixpkgs.nixlore.dev>
References: <284278@nixpkgs.nixlore.dev> <284278.patch.f8ef251d8eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284278#discussion_r1477423258
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-maintenance-mode";
> -  version = "0.19.0";
> +  version = "0.21.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
