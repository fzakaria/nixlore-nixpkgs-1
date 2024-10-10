From: "kototama" <kototama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add cabal chat cli
Date: Thu, 10 Oct 2024 16:46:56 +0000
Message-ID: <346496.rc1795795564@nixpkgs.nixlore.dev>
In-Reply-To: <346496.rc1795771417@nixpkgs.nixlore.dev>
References: <346496@nixpkgs.nixlore.dev> <346496.rc1795771417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346496#discussion_r1795795564
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabal-cli/package.nix b/pkgs/by-name/ca/cabal-cli/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "cabal-cli";
> +  version = "15.0.2";

Thanks, I have fixed it
