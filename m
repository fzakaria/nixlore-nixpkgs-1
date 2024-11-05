From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rakarrack: fix ALSA plugins load path using alsa-lib drop-in wrapper
Date: Tue, 05 Nov 2024 15:21:42 +0000
Message-ID: <278293.rc1829547350@nixpkgs.nixlore.dev>
In-Reply-To: <278293.patch.26ae57c0161c@nixpkgs.nixlore.dev>
References: <278293@nixpkgs.nixlore.dev> <278293.patch.26ae57c0161c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278293#discussion_r1829547350
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-lib-with-plugins/package.nix b/pkgs/by-name/al/alsa-lib-with-plugins/package.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, pkgs

Please format with the new formatter.
