From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svg2tikz: 3.3.0 -> 3.3.1
Date: Sun, 25 May 2025 04:38:45 +0000
Message-ID: <410695.rc2106082483@nixpkgs.nixlore.dev>
In-Reply-To: <410695.patch.0007b300992c@nixpkgs.nixlore.dev>
References: <410695@nixpkgs.nixlore.dev> <410695.patch.0007b300992c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410695#discussion_r2106082483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svg2tikz/default.nix b/pkgs/development/python-modules/svg2tikz/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "svg2tikz";
> -  version = "3.3.0";
> +  version = "3.3.1";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
