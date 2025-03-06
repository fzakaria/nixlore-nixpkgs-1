From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hydrus: 609 -> 612, move to by-name, fix on darwin
Date: Thu, 06 Mar 2025 22:38:30 +0000
Message-ID: <387547.rc1984145608@nixpkgs.nixlore.dev>
In-Reply-To: <387547.rc1984104178@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev> <387547.rc1984104178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547#discussion_r1984145608
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
> @@ -0,0 +1,172 @@
> +{
> +  lib,
> +  stdenv,
> +  python3Packages,
> +  fetchFromGitHub,
> +  libsForQt5,

Indeed, good catch! Should be fixed now.
