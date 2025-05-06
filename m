From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymiele: 0.2.0 -> 0.4.3
Date: Tue, 06 May 2025 16:11:15 +0000
Message-ID: <403969.rc2075811452@nixpkgs.nixlore.dev>
In-Reply-To: <403969.patch.398460c6e293@nixpkgs.nixlore.dev>
References: <403969@nixpkgs.nixlore.dev> <403969.patch.398460c6e293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403969#discussion_r2075811452
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymiele/default.nix b/pkgs/development/python-modules/pymiele/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pymiele";
> -  version = "0.2.0";
> +  version = "0.4.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.13";
```
