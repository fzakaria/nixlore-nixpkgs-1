From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-docs-theme: 2024.6 -> 2024.10
Date: Wed, 30 Oct 2024 13:02:11 +0000
Message-ID: <352284.rc1822579631@nixpkgs.nixlore.dev>
In-Reply-To: <352284.patch.ea22e00b7542@nixpkgs.nixlore.dev>
References: <352284@nixpkgs.nixlore.dev> <352284.patch.ea22e00b7542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352284#discussion_r1822579631
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-docs-theme/default.nix b/pkgs/development/python-modules/python-docs-theme/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "python-docs-theme";
> -  version = "2024.6";
> +  version = "2024.10";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
