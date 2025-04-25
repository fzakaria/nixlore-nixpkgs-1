From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vtk: 9.2.6 -> 9.4.2
Date: Fri, 25 Apr 2025 12:11:14 +0000
Message-ID: <385080.rc2060125150@nixpkgs.nixlore.dev>
In-Reply-To: <385080.patch.c6bc140c8b54@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev> <385080.patch.c6bc140c8b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080#discussion_r2060125150
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18178,7 +18178,7 @@ self: super: with self; {
>  
>    vtjp = callPackage ../development/python-modules/vtjp { };
>  
> -  vtk = toPythonModule (pkgs.vtk_9.override {
> +  vtk = toPythonModule (pkgs.vtk_9_2.override {

```suggestion
  vtk = toPythonModule (pkgs.vtk_9.override {
```
should work once https://github.com/NixOS/nixpkgs/pull/401727 is merged.
