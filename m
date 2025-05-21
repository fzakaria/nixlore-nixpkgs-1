From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-leaflet: 0.31.0 -> 0.32.0
Date: Wed, 21 May 2025 00:15:26 +0000
Message-ID: <408707.rc2099068074@nixpkgs.nixlore.dev>
In-Reply-To: <408707.patch.7610f15ab83b@nixpkgs.nixlore.dev>
References: <408707@nixpkgs.nixlore.dev> <408707.patch.7610f15ab83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408707#discussion_r2099068074
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-leaflet/default.nix b/pkgs/development/python-modules/django-leaflet/default.nix
> @@ -9,15 +9,15 @@
>  
>  buildPythonPackage rec {
>    pname = "django-leaflet";
> -  version = "0.31.0";
> +  version = "0.32.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
