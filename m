From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.stravalib:_1.6_=E2=86=92_2.0?=
Date: Tue, 13 Aug 2024 14:50:46 +0000
Message-ID: <334398.rc1715436941@nixpkgs.nixlore.dev>
In-Reply-To: <334398.patch.5ccaa56a4644@nixpkgs.nixlore.dev>
References: <334398@nixpkgs.nixlore.dev> <334398.patch.5ccaa56a4644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334398#discussion_r1715436941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravalib/default.nix b/pkgs/development/python-modules/stravalib/default.nix
> @@ -15,16 +15,16 @@
> [...]
>      owner = "stravalib";
>      repo = "stravalib";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-U+QlSrijvT77/m+yjhFxbcVTQe51J+PR4Kc8N+qG+wI=";
> +    hash = "sha256-uF29fK+ZSSO688zKYYiSEygBUJZ6NBcvdgGgz3I1I6Q=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
and `dependencies`
