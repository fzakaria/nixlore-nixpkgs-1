From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cmd2: 2.6.0 -> 2.6.1
Date: Sun, 15 Jun 2025 03:14:11 +0000
Message-ID: <416827.rc2147410368@nixpkgs.nixlore.dev>
In-Reply-To: <416827.patch.005caecf0535@nixpkgs.nixlore.dev>
References: <416827@nixpkgs.nixlore.dev> <416827.patch.005caecf0535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416827#discussion_r2147410368
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
> @@ -20,14 +20,14 @@
>  
>  buildPythonPackage rec {
>    pname = "cmd2";
> -  version = "2.6.0";
> +  version = "2.6.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
