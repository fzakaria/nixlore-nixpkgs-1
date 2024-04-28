From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyphen: 0.14.0 -> 0.15.0
Date: Sun, 28 Apr 2024 14:53:44 +0000
Message-ID: <307416.rc1582196464@nixpkgs.nixlore.dev>
In-Reply-To: <307416.patch.9b2ca9d6269f@nixpkgs.nixlore.dev>
References: <307416@nixpkgs.nixlore.dev> <307416.patch.9b2ca9d6269f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307416#discussion_r1582196464
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pyphen";
> -  version = "0.14.0";
> +  version = "0.15.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
