From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xpad-noone: init
Date: Sat, 15 Mar 2025 10:03:40 +0000
Message-ID: <389752.rc1996710624@nixpkgs.nixlore.dev>
In-Reply-To: <389752.patch.c33e419dd184@nixpkgs.nixlore.dev>
References: <389752@nixpkgs.nixlore.dev> <389752.patch.c33e419dd184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389752#discussion_r1996710624
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -122,6 +122,7 @@
>    ./hardware/wooting.nix
>    ./hardware/xone.nix
>    ./hardware/xpadneo.nix
> +  ./hardware/xpad-noone.nix

New modules need a release notes entry: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md
