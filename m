From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Thu, 02 Nov 2023 17:54:18 +0000
Message-ID: <264552.rc1380586657@nixpkgs.nixlore.dev>
In-Reply-To: <264552.rc1378356796@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.rc1378356796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1380586657
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchdogd/package.nix b/pkgs/by-name/wa/watchdogd/package.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, libite, libuev
> +, libconfuse }:

I had it this way but nixpkgs-fmt reformatted it again.
