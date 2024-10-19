From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mkdocstrings: 0.26.1 -> 0.26.2
Date: Sat, 19 Oct 2024 13:02:30 +0000
Message-ID: <349761.rc1807320425@nixpkgs.nixlore.dev>
In-Reply-To: <349761.patch.54db2d51cc4d@nixpkgs.nixlore.dev>
References: <349761@nixpkgs.nixlore.dev> <349761.patch.54db2d51cc4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349761#discussion_r1807320425
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocstrings/default.nix b/pkgs/development/python-modules/mkdocstrings/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "mkdocstrings";
> -  version = "0.26.1";
> +  version = "0.26.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
