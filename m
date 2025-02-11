From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.objsize: 0.7.0 -> 0.7.1
Date: Tue, 11 Feb 2025 21:27:52 +0000
Message-ID: <381190.rc1951632858@nixpkgs.nixlore.dev>
In-Reply-To: <381190.patch.d4b36060b71c@nixpkgs.nixlore.dev>
References: <381190@nixpkgs.nixlore.dev> <381190.patch.d4b36060b71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381190#discussion_r1951632858
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objsize/default.nix b/pkgs/development/python-modules/objsize/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "objsize";
> -  version = "0.7.0";
> +  version = "0.7.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
