From: "theneosloth" <theneosloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Thu, 31 Oct 2024 09:22:36 +0000
Message-ID: <352558.rc1824133968@nixpkgs.nixlore.dev>
In-Reply-To: <352558.rc1824128638@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.rc1824128638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1824133968
X-GitHub-Login: theneosloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  fetchFromGitLab,
> +  mkTclDerivation,
> +}:
> +
> +mkTclDerivation rec {
> +  pname = "jimlib";
> +  version = "0.15.0-unstable-2024-10-31";

The git tag hasn't been updated in several years. This is the version in the source file, but there have been more commits since then that haven't bumped the version. Let me know if there's a more appropriate way to tag this
