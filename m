From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-silk: 5.2.0 -> 5.3.0
Date: Mon, 04 Nov 2024 13:19:52 +0000
Message-ID: <353538.rc1827720966@nixpkgs.nixlore.dev>
In-Reply-To: <353538.patch.f5048d4a6daf@nixpkgs.nixlore.dev>
References: <353538@nixpkgs.nixlore.dev> <353538.patch.f5048d4a6daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353538#discussion_r1827720966
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-silk/default.nix b/pkgs/development/python-modules/django-silk/default.nix
> @@ -25,7 +25,7 @@
>  
>  buildPythonPackage rec {
>    pname = "django-silk";
> -  version = "5.2.0";
> +  version = "5.3.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
