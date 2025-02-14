From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.1.7 -> 8.1.8
Date: Fri, 14 Feb 2025 12:56:01 +0000
Message-ID: <381664.rc1956108011@nixpkgs.nixlore.dev>
In-Reply-To: <381664.patch.fc223e48a00c@nixpkgs.nixlore.dev>
References: <381664@nixpkgs.nixlore.dev> <381664.patch.fc223e48a00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381664#discussion_r1956108011
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -12,23 +12,24 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "click";
> -  version = "8.1.7";
> -  format = "setuptools";
> +  version = "8.1.8";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
