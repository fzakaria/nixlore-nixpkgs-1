From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pegasus: update unstable-2023-05-22 -> unstable-2023-12-05
Date: Sat, 13 Jan 2024 01:09:05 +0000
Message-ID: <277929.rc1451067442@nixpkgs.nixlore.dev>
In-Reply-To: <277929.rc1450998548@nixpkgs.nixlore.dev>
References: <277929@nixpkgs.nixlore.dev> <277929.rc1450998548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277929#discussion_r1451067442
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
> @@ -2,41 +2,37 @@
> [...]
>  , cmake
> -, qtbase
> -, qtgraphicaleffects
> -, qtmultimedia
> -, qtsvg
> -, qttools
> -, qtx11extras
> +, libsForQt5

I mistakenly tried this file outside using callPackage instead of libsForQt5.callPackage and thought "where is all of the qt related packages". Now I now why this doesn't work. Will revert back to using qtbase etc. from the arguments.

thanks
