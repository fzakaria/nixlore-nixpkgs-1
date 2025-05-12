From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-widget-tweaks: 1.5.0 -> 1.5.1
Date: Mon, 12 May 2025 20:38:14 +0000
Message-ID: <406343.rc2085427558@nixpkgs.nixlore.dev>
In-Reply-To: <406343.patch.e98f25a399ad@nixpkgs.nixlore.dev>
References: <406343@nixpkgs.nixlore.dev> <406343.patch.e98f25a399ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406343#discussion_r2085427558
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-widget-tweaks/default.nix b/pkgs/development/python-modules/django-widget-tweaks/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-widget-tweaks";
> -  version = "1.5.0";
> +  version = "1.5.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
