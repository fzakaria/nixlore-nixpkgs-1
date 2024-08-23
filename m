From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reptor: 0.21 -> 0.22
Date: Fri, 23 Aug 2024 19:19:17 +0000
Message-ID: <336709.rc1729419811@nixpkgs.nixlore.dev>
In-Reply-To: <336709.patch.e553110e2944@nixpkgs.nixlore.dev>
References: <336709@nixpkgs.nixlore.dev> <336709.patch.e553110e2944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336709#discussion_r1729419811
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reptor/default.nix b/pkgs/development/python-modules/reptor/default.nix
> @@ -30,7 +30,7 @@
>  
>  buildPythonPackage rec {
>    pname = "reptor";
> -  version = "0.21";
> +  version = "0.22";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
