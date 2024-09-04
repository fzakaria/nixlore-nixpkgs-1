From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Wed, 04 Sep 2024 21:10:27 +0000
Message-ID: <302959.rc1744499553@nixpkgs.nixlore.dev>
In-Reply-To: <302959.rc1743228495@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.rc1743228495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1744499553
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
> @@ -1,38 +1,90 @@
> [...]
> -, stdenv
> -, fetchFromGitLab
> -, gitUpdater
> +{
> +  callPackage,
> +  lib,
> +  autoreconfHook,
> +  systemd,

Good point. I addressed this in 020e74babc88fbf7f156265f1714d1254fbe5ff2
