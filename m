From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rakarrack: fix ALSA plugins load path using alsa-lib drop-in wrapper
Date: Sat, 08 Feb 2025 09:23:52 +0000
Message-ID: <278293.rc1947550143@nixpkgs.nixlore.dev>
In-Reply-To: <278293.rc1829547350@nixpkgs.nixlore.dev>
References: <278293@nixpkgs.nixlore.dev> <278293.rc1829547350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278293#discussion_r1947550143
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, pkgs

`alsa-with-plugins` has already been merged in a different PR and doesn't need to be touched here. So, reformatting might be better put into a different PR. Reformatted `rakarrack`, though.
