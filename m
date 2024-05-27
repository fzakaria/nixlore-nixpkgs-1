From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-fixup: init at 1.6.1
Date: Mon, 27 May 2024 05:56:18 +0000
Message-ID: <313884.rc1615508159@nixpkgs.nixlore.dev>
In-Reply-To: <313884.rc1614395914@nixpkgs.nixlore.dev>
References: <313884@nixpkgs.nixlore.dev> <313884.rc1614395914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313884#discussion_r1615508159
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fixup/package.nix b/pkgs/by-name/gi/git-fixup/package.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchFromGitHub, makeWrapper, git, coreutils, gnused, gnugrep }:
> +
> +stdenv.mkDerivation (finalAttrs: {

Thanks for the hint, I've applied it and rebased the branch.
