From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Thu, 01 Feb 2024 23:14:22 +0000
Message-ID: <283431.rc1475290944@nixpkgs.nixlore.dev>
In-Reply-To: <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev> <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#discussion_r1475290944
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsc/package.nix b/pkgs/by-name/gs/gsc/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchgit, cmake }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gsc";
> +  version = "1.2";

Are you sure about the version? https://git.launchpad.net/gsc/tree/debian/control?id=c6c29f0d6288ca42c32c6ead2f01e86662a2126a says 1.1.

But I'm not sure. At a glance, the code in the launchpad repo doesn't really match either the [1.1.](http://cdsarc.u-strasbg.fr/ftp/cats/bincats/GSC_1.1) or the [1.2](http://cdsarc.u-strasbg.fr/ftp/cats/bincats/GSC_1.2) version linked from the more authoritative [STScI website](https://gsss.stsci.edu/Catalogs/Catalogs.htm). Is there a reason to use the launchpad source and not the STSci package?
