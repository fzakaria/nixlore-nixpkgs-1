From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.gunicorn: 22.0.0 -> 23.0.0
Date: Sun, 18 Aug 2024 21:02:16 +0000
Message-ID: <334522.rc1721055633@nixpkgs.nixlore.dev>
In-Reply-To: <334522.patch.65e73f4d7aed@nixpkgs.nixlore.dev>
References: <334522@nixpkgs.nixlore.dev> <334522.patch.65e73f4d7aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334522#discussion_r1721055633
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gunicorn/default.nix b/pkgs/development/python-modules/gunicorn/default.nix
> @@ -22,7 +22,7 @@
>  
>  buildPythonPackage rec {
>    pname = "gunicorn";
> -  version = "22.0.0";
> +  version = "23.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.7";
```
