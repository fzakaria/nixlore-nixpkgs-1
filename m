From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cachecontrol: 0.14.0 -> 0.14.1
Date: Mon, 11 Nov 2024 13:44:30 +0000
Message-ID: <354297.rc1836696815@nixpkgs.nixlore.dev>
In-Reply-To: <354297.patch.31c6a65ecad4@nixpkgs.nixlore.dev>
References: <354297@nixpkgs.nixlore.dev> <354297.patch.31c6a65ecad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354297#discussion_r1836696815
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "cachecontrol";
> -  version = "0.14.0";
> +  version = "0.14.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
