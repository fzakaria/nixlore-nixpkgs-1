From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylsp-mypy: 0.6.9 -> 0.7.0
Date: Thu, 30 Jan 2025 22:51:12 +0000
Message-ID: <378065.rc1936396203@nixpkgs.nixlore.dev>
In-Reply-To: <378065.patch.a5d21b978ba9@nixpkgs.nixlore.dev>
References: <378065@nixpkgs.nixlore.dev> <378065.patch.a5d21b978ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378065#discussion_r1936396203
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylsp-mypy/default.nix b/pkgs/development/python-modules/pylsp-mypy/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pylsp-mypy";
> -  version = "0.6.9";
> +  version = "0.7.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
