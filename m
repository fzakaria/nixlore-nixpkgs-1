From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikit: init at 4.4-unstable-2022-10-17
Date: Thu, 26 Sep 2024 19:09:48 +0000
Message-ID: <344508.rc1777611400@nixpkgs.nixlore.dev>
In-Reply-To: <344508.rc1777587582@nixpkgs.nixlore.dev>
References: <344508@nixpkgs.nixlore.dev> <344508.rc1777587582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344508#discussion_r1777611400
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikit/package.nix b/pkgs/by-name/wi/wikit/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  lib,
> +  mkYarnPackage,
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  nix-update-script,
> +}:
> +let
> +  self = mkYarnPackage {

Ops, my bad, I didn't find anything about the `mkYarnPackage` deprecation on https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md.

I replaced it with yarn hooks.
