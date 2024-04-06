From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arviz: 0.17.1 -> 0.18.0
Date: Sat, 06 Apr 2024 19:11:06 +0000
Message-ID: <301743.rc1554656321@nixpkgs.nixlore.dev>
In-Reply-To: <301743.patch.b993e9c7b3d3@nixpkgs.nixlore.dev>
References: <301743@nixpkgs.nixlore.dev> <301743.patch.b993e9c7b3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301743#discussion_r1554656321
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -31,7 +32,7 @@
>  
>  buildPythonPackage rec {
>    pname = "arviz";
> -  version = "0.17.1";
> +  version = "0.18.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
