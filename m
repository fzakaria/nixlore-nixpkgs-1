From: "Xelden" <Xelden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazylibrarian: init at 0-unstable-2025-07-08
Date: Tue, 14 Apr 2026 01:37:39 +0000
Message-ID: <423722.rc3076681068@nixpkgs.nixlore.dev>
In-Reply-To: <423722.rc3035846483@nixpkgs.nixlore.dev>
References: <423722@nixpkgs.nixlore.dev> <423722.rc3035846483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423722#discussion_r3076681068
X-GitHub-Login: Xelden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazylibrarian/package.nix b/pkgs/by-name/la/lazylibrarian/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  lib,
> +  nix-update-script,
> +  python3Packages,
> +  calibreSupport ? true,
> +  ffmpegSupport ? true,
> +}:
> +let
> +  ez_setup = python3Packages.buildPythonPackage rec {

> We should make those proper python packages.

Should I add them as commits on this PR?
