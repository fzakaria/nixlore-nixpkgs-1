From: "bornedj" <bornedj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sat, 28 Sep 2024 23:05:07 +0000
Message-ID: <343326.rc1779814645@nixpkgs.nixlore.dev>
In-Reply-To: <343326.rc1779810872@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.rc1779810872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1779814645
X-GitHub-Login: bornedj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  mkYarnPackage,
> +  fetchYarnDeps,
> +  fetchFromGitHub,
> +}:
> +
> +mkYarnPackage rec {

I was working on a rework to this while you were reviewing. I've switch to a `stdenv.mkDerivation` with the yarn hooks in my latest commit.
