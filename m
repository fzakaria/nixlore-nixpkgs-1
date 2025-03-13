From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.symspellpy: 6.7.8 -> 6.9.0
Date: Thu, 13 Mar 2025 20:57:24 +0000
Message-ID: <389132.rc1994294120@nixpkgs.nixlore.dev>
In-Reply-To: <389132.patch.12c9b5996b21@nixpkgs.nixlore.dev>
References: <389132@nixpkgs.nixlore.dev> <389132.patch.12c9b5996b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389132#discussion_r1994294120
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symspellpy/default.nix b/pkgs/development/python-modules/symspellpy/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "symspellpy";
> -  version = "6.7.8";
> +  version = "6.9.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
