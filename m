From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 14:34:50 +0000
Message-ID: <315176.rc1617368420@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1616638976@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1616638976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1617368420
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libncurses.nix
> @@ -0,0 +1,25 @@
> [...]
> +  lib,
> +  versionInfo,
> +  mkDerivation,
> +  libncurses-tinfo,
> +  ...
> +}:
> +mkDerivation {
> +  path = "lib/ncurses/ncurses";

I am fine dealing with this later, but I think `termcapw` is a wide char thing that is in fact buildable from upstream? I recall seeing such things when updating the pkg config metadata for that package.
