From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyathena: 3.10.0 -> 3.12.0
Date: Mon, 16 Dec 2024 14:57:17 +0000
Message-ID: <365529.rc1886964459@nixpkgs.nixlore.dev>
In-Reply-To: <365529.patch.0540153fd551@nixpkgs.nixlore.dev>
References: <365529@nixpkgs.nixlore.dev> <365529.patch.0540153fd551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365529#discussion_r1886964459
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyathena/default.nix b/pkgs/development/python-modules/pyathena/default.nix
> @@ -17,14 +17,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pyathena";
> -  version = "3.10.0";
> +  version = "3.11.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
