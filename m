From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ssg: init at 0.0.8
Date: Wed, 24 Apr 2024 17:39:19 +0000
Message-ID: <294847.rc1578280629@nixpkgs.nixlore.dev>
In-Reply-To: <294847.patch.d6a1db472229@nixpkgs.nixlore.dev>
References: <294847@nixpkgs.nixlore.dev> <294847.patch.d6a1db472229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294847#discussion_r1578280629
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssg/default.nix b/pkgs/development/python-modules/ssg/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, fetchpatch
> +
> +, python
> +
> +, unittestCheckHook
> +
> +, setuptools
> +

```suggestion
, unittestCheckHook
, setuptools
```
