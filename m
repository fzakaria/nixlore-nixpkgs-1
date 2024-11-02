From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.enocean: remove enum-compat
Date: Sat, 02 Nov 2024 17:47:21 +0000
Message-ID: <349763.rc1826608744@nixpkgs.nixlore.dev>
In-Reply-To: <349763.patch.aa64cd2505cd@nixpkgs.nixlore.dev>
References: <349763@nixpkgs.nixlore.dev> <349763.patch.aa64cd2505cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349763#discussion_r1826608744
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enocean/default.nix b/pkgs/development/python-modules/enocean/default.nix
> @@ -1,28 +1,33 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "enocean";
>    version = "0.60.1";
>    pyproject = true;
>  
> +  disabled = pythonOlder "3.7";
> +

We no longer have Python 3.7 in-tree, so this does nothing.

```suggestion
```
