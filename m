From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 06:03:46 +0000
Message-ID: <330069.rc1692553319@nixpkgs.nixlore.dev>
In-Reply-To: <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev> <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069#discussion_r1692553319
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix
> @@ -1,5 +1,34 @@
> [...]
> +{
> +  lib,
> +  mkDerivation,
> +  libufs,
> +  compatIfNeeded,
> +  withUfs ? true,
> +  withMsdosfs ? true,
> +}:

Is there a reason it makes more sense to combine them in 14.1, or is this something we should have done in 14.0?
