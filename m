From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mkdocs-git-authors-plugin: 0.9.0 -> 0.9.2
Date: Sat, 07 Dec 2024 14:07:16 +0000
Message-ID: <362702.rc1874488978@nixpkgs.nixlore.dev>
In-Reply-To: <362702.patch.86e0d389a86d@nixpkgs.nixlore.dev>
References: <362702@nixpkgs.nixlore.dev> <362702.patch.86e0d389a86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362702#discussion_r1874488978
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix b/pkgs/development/python-modules/mkdocs-git-authors-plugin/default.nix
> @@ -8,16 +8,16 @@
>  
>  buildPythonPackage rec {
>    pname = "mkdocs-git-authors-plugin";
> -  version = "0.9.0";
> +  version = "0.9.2";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
