From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: unstable-2022-11-07 -> unstable-2023-09-14
Date: Mon, 29 Jul 2024 17:09:30 +0000
Message-ID: <330854.rc1695576994@nixpkgs.nixlore.dev>
In-Reply-To: <330854.patch.ed734e5eba25@nixpkgs.nixlore.dev>
References: <330854@nixpkgs.nixlore.dev> <330854.patch.ed734e5eba25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330854#discussion_r1695576994
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-fuzzy/default.nix b/pkgs/development/python-modules/scikit-fuzzy/default.nix
> @@ -2,51 +2,26 @@
> [...]
>    pytest7CheckHook,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "scikit-fuzzy";
> -  version = "unstable-2022-11-07";
> +  version = "unstable-2023-09-14";

When updating please use the new versioning schema for unstable version.

```suggestion
  version = "0.4.2-unstable-2023-09-14";
```
