From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plugwise: 1.6.4 -> 1.7.2
Date: Sun, 02 Mar 2025 20:49:59 +0000
Message-ID: <380451.rc1976713302@nixpkgs.nixlore.dev>
In-Reply-To: <380451.patch.63126e99ece4@nixpkgs.nixlore.dev>
References: <380451@nixpkgs.nixlore.dev> <380451.patch.63126e99ece4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380451#discussion_r1976713302
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugwise/default.nix b/pkgs/development/python-modules/plugwise/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "plugwise";
> -  version = "1.6.4";
> +  version = "1.7.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.12";
```
