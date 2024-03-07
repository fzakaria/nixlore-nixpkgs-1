From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.django-model-utils: 4.3.1 -> 4.4.0
Date: Thu, 07 Mar 2024 16:33:02 +0000
Message-ID: <288438.rc1516481574@nixpkgs.nixlore.dev>
In-Reply-To: <288438.patch.31ab96a69959@nixpkgs.nixlore.dev>
References: <288438@nixpkgs.nixlore.dev> <288438.patch.31ab96a69959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288438#discussion_r1516481574
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-model-utils/default.nix b/pkgs/development/python-modules/django-model-utils/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-model-utils";
> -  version = "4.3.1";
> +  version = "4.4.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
