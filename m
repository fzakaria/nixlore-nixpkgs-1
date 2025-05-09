From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-docs-theme: 2025.2 -> 2025.4.1
Date: Fri, 09 May 2025 20:03:56 +0000
Message-ID: <405391.rc2082425092@nixpkgs.nixlore.dev>
In-Reply-To: <405391.patch.484137521e39@nixpkgs.nixlore.dev>
References: <405391@nixpkgs.nixlore.dev> <405391.patch.484137521e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405391#discussion_r2082425092
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-docs-theme/default.nix b/pkgs/development/python-modules/python-docs-theme/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "python-docs-theme";
> -  version = "2025.2";
> +  version = "2025.4.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.12";
```
