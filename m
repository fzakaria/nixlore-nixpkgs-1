From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pathlib-abc: 0.3.1 -> 0.4.1
Date: Mon, 31 Mar 2025 03:56:55 +0000
Message-ID: <392344.rc2020384738@nixpkgs.nixlore.dev>
In-Reply-To: <392344.patch.ab3280882604@nixpkgs.nixlore.dev>
References: <392344@nixpkgs.nixlore.dev> <392344.patch.ab3280882604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392344#discussion_r2020384738
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pathlib-abc/default.nix b/pkgs/development/python-modules/pathlib-abc/default.nix
> @@ -9,15 +9,15 @@
>  
>  buildPythonPackage rec {
>    pname = "pathlib-abc";
> -  version = "0.3.1";
> +  version = "0.4.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
