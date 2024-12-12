From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pebble: 5.0.7 -> 5.1.0
Date: Thu, 12 Dec 2024 15:06:38 +0000
Message-ID: <364575.rc1882333166@nixpkgs.nixlore.dev>
In-Reply-To: <364575.patch.c00cce69f6e3@nixpkgs.nixlore.dev>
References: <364575@nixpkgs.nixlore.dev> <364575.patch.c00cce69f6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364575#discussion_r1882333166
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pebble/default.nix b/pkgs/development/python-modules/pebble/default.nix
> @@ -9,15 +9,15 @@
>  
>  buildPythonPackage rec {
>    pname = "pebble";
> -  version = "5.0.7";
> +  version = "5.1.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
