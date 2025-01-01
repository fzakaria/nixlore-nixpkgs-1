From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.django-modelcluster: 6.3 -> 6.4
Date: Wed, 01 Jan 2025 15:35:44 +0000
Message-ID: <368280.rc1900419560@nixpkgs.nixlore.dev>
In-Reply-To: <368280.patch.97d8d573562f@nixpkgs.nixlore.dev>
References: <368280@nixpkgs.nixlore.dev> <368280.patch.97d8d573562f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368280#discussion_r1900419560
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-modelcluster/default.nix b/pkgs/development/python-modules/django-modelcluster/default.nix
> @@ -13,16 +13,16 @@
>  
>  buildPythonPackage rec {
>    pname = "django-modelcluster";
> -  version = "6.3";
> +  version = "6.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
