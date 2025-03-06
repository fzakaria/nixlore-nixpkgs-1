From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hydrus: 609 -> 612, move to by-name, fix on darwin
Date: Thu, 06 Mar 2025 21:54:01 +0000
Message-ID: <387547.rc1984104178@nixpkgs.nixlore.dev>
In-Reply-To: <387547.patch.cb9fc3024535@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev> <387547.patch.cb9fc3024535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547#discussion_r1984104178
X-GitHub-Login: D4ndellion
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

in [`4b01a04` (#387547)](https://github.com/NixOS/nixpkgs/pull/387547/commits/4b01a042c983f43e668a730ef2c27f69a4e0f532) it seems like you downgraded hydrus from qt6 to qt5? hydrus does not support qt5 officially
