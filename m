From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.skein: unbreak by patching distutils,
Date: Thu, 09 May 2024 05:38:25 +0000
Message-ID: <310218.rc1594988112@nixpkgs.nixlore.dev>
In-Reply-To: <310218.patch.98b932ea86da@nixpkgs.nixlore.dev>
References: <310218@nixpkgs.nixlore.dev> <310218.patch.98b932ea86da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310218#discussion_r1594988112
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -10,6 +11,7 @@
>  , hadoop
>  , pytestCheckHook
>  , python
> +, versioneer

```suggestion
, setuptools
, versioneer
```
