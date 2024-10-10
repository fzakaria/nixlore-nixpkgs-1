From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylint-django: 2.5.4 -> 2.6.0
Date: Thu, 10 Oct 2024 22:35:01 +0000
Message-ID: <347653.rc1796170703@nixpkgs.nixlore.dev>
In-Reply-To: <347653.patch.08248ac3bfff@nixpkgs.nixlore.dev>
References: <347653@nixpkgs.nixlore.dev> <347653.patch.08248ac3bfff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347653#discussion_r1796170703
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pylint-django";
> -  version = "2.5.4";
> +  version = "2.6.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
