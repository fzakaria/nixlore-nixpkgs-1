From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xattr: 0.10.1 -> 1.0.0
Date: Fri, 08 Dec 2023 16:55:09 +0000
Message-ID: <270378.rc1420781086@nixpkgs.nixlore.dev>
In-Reply-To: <270378.patch.d62ee2774db6@nixpkgs.nixlore.dev>
References: <270378@nixpkgs.nixlore.dev> <270378.patch.d62ee2774db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270378#discussion_r1420781086
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xattr/default.nix b/pkgs/development/python-modules/xattr/default.nix
> @@ -8,14 +8,14 @@
>  
>  buildPythonPackage rec {
>    pname = "xattr";
> -  version = "0.10.1";
> +  version = "1.0.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
