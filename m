From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinctui: init at 2.7.1
Date: Thu, 28 Dec 2023 15:13:06 +0000
Message-ID: <276541.rc1437727457@nixpkgs.nixlore.dev>
In-Reply-To: <276541.rc1437200771@nixpkgs.nixlore.dev>
References: <276541@nixpkgs.nixlore.dev> <276541.rc1437200771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276541#discussion_r1437727457
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boinctui/package.nix b/pkgs/by-name/bo/boinctui/package.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, expat, ncurses, openssl }:
> +
> +stdenv.mkDerivation {
> +  pname = "boinctui";
> +  version = "2.7.1";

Please check [this section](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) of the documentation:

> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

As there are no tags/releases on that repository and it is using a fetched commit, it should use the indicated format.
