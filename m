From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Tue, 24 Dec 2024 17:25:20 +0000
Message-ID: <358029.rc1896887742@nixpkgs.nixlore.dev>
In-Reply-To: <358029.patch.d2d7c7e3e36e@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev> <358029.patch.d2d7c7e3e36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#discussion_r1896887742
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff/default.nix b/pkgs/development/python-modules/ruff/default.nix
> @@ -0,0 +1,28 @@
> +{
> +  buildPythonPackage,
> +  pkgs,

This effectively breaks cross-compilation.
