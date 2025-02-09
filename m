From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] python3Packages.xdis: 6.1.1 -> 6.1.3
Date: Sun, 09 Feb 2025 20:33:26 +0000
Message-ID: <380517.rc1948233639@nixpkgs.nixlore.dev>
In-Reply-To: <380517.rc1948233287@nixpkgs.nixlore.dev>
References: <380517@nixpkgs.nixlore.dev> <380517.rc1948233287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380517#discussion_r1948233639
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -86,7 +62,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Python cross-version byte-code disassembler and marshal routines";
>      homepage = "https://github.com/rocky/python-xdis";
> -    changelog = "https://github.com/rocky/python-xdis/releases/tag/${version}";
> +    changelog = "https://github.com/rocky/python-xdis/releases/tag/${src.tag}";

This wasn't my choice, it was made in the mass-update PR. It would require another PR to master to fix before being backported, which IMO can wait until the next update PR.
