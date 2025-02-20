From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mathutils: fix on python 3.13
Date: Thu, 20 Feb 2025 17:39:54 +0000
Message-ID: <383701.rc1964074276@nixpkgs.nixlore.dev>
In-Reply-To: <383701.patch.09db5cce97a0@nixpkgs.nixlore.dev>
References: <383701@nixpkgs.nixlore.dev> <383701.patch.09db5cce97a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383701#discussion_r1964074276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -25,10 +29,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "mathutils" ];
>  
> -  meta = with lib; {
> +  meta = {
>      description = "A general math utilities library providing Matrix, Vector, Quaternion, Euler and Color classes, written in C for speed";

```suggestion
    description = "General math utilities library providing Matrix, Vector, Quaternion, Euler and Color classes, written in C for speed";
```
