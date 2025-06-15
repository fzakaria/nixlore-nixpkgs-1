From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dramatiq: 1.17.1 -> 1.18.0
Date: Sun, 15 Jun 2025 13:26:55 +0000
Message-ID: <416541.rc2147963535@nixpkgs.nixlore.dev>
In-Reply-To: <416541.patch.dbc821a8402d@nixpkgs.nixlore.dev>
References: <416541@nixpkgs.nixlore.dev> <416541.patch.dbc821a8402d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416541#discussion_r2147963535
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq/default.nix b/pkgs/development/python-modules/dramatiq/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "dramatiq";
> -  version = "1.17.1";
> +  version = "1.18.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
