From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: unstable-2022-11-07 -> unstable-2023-09-14
Date: Fri, 09 Aug 2024 22:29:41 +0000
Message-ID: <330854.rc1712296570@nixpkgs.nixlore.dev>
In-Reply-To: <330854.patch.ed734e5eba25@nixpkgs.nixlore.dev>
References: <330854@nixpkgs.nixlore.dev> <330854.patch.ed734e5eba25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330854#discussion_r1712296570
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-fuzzy/default.nix b/pkgs/development/python-modules/scikit-fuzzy/default.nix
> @@ -1,52 +1,30 @@
> [...]
>    pname = "scikit-fuzzy";
> -  version = "unstable-2022-11-07";
> +  version = "0.4.2-unstable-2023-09-14";
>    pyproject = true;
>  
> -  # code depends on distutils
> -  disabled = pythonAtLeast "3.12";
> +  disabled = pythonAtLeast "3.9";

```suggestion
  disabled = pythonOlder "3.9";
```
