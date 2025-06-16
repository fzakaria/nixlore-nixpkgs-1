From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dput-ng: Add missing dependency python3Packages.distro-info, install required configuration files
Date: Mon, 16 Jun 2025 23:04:59 +0000
Message-ID: <417346.rc2151037083@nixpkgs.nixlore.dev>
In-Reply-To: <417346.rc2150983954@nixpkgs.nixlore.dev>
References: <417346@nixpkgs.nixlore.dev> <417346.rc2150983954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417346#discussion_r2151037083
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distro-info/default.nix b/pkgs/development/python-modules/distro-info/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  fetchFromGitLab,
> +  lib,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "distro-info";
> +  version = "1.13";

> is there some reason it needs to be reordered above `src`?

That's the convention.
