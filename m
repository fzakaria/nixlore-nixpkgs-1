From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add a few missing dependencies
Date: Sat, 23 Nov 2024 16:57:51 +0000
Message-ID: <357675.rc1855226974@nixpkgs.nixlore.dev>
In-Reply-To: <357675.patch.ffbe28a0202f@nixpkgs.nixlore.dev>
References: <357675@nixpkgs.nixlore.dev> <357675.patch.ffbe28a0202f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357675#discussion_r1855226974
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
> @@ -1,17 +1,21 @@
> [...]
> +  autoconf,
> +  automake,
> +  curl,
> +  buildPackages,
> +  re2c,
> +  gpm,
> +  libarchive,
> +  nix-update-script,

Please separate the reformat out too.
