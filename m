From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pylast: 5.3.0 -> 5.4.0
Date: Sat, 01 Mar 2025 14:59:21 +0000
Message-ID: <386045.rc1976433942@nixpkgs.nixlore.dev>
In-Reply-To: <386045.patch.145fa2ff35ae@nixpkgs.nixlore.dev>
References: <386045@nixpkgs.nixlore.dev> <386045.patch.145fa2ff35ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386045#discussion_r1976433942
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylast/default.nix b/pkgs/development/python-modules/pylast/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pylast";
> -  version = "5.3.0";
> +  version = "5.4.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
