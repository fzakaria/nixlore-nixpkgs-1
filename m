From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Thu, 22 Aug 2024 09:37:55 +0000
Message-ID: <317377.rc1726714390@nixpkgs.nixlore.dev>
In-Reply-To: <317377.rc1724155888@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.rc1724155888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1726714390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  hatchling,
> +  more-itertools,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage {
> +  pname = "patchpy";
> +  version = "0-unstable-2024-05-26";

We can probably guess the version when the version in pyproject.toml is updated https://github.com/MatthewScholefield/patchpy/commit/e00735b6a267bd8f3ed44b18a8c0cbab5c7bd0a0
