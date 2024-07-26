From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 14:26:52 +0000
Message-ID: <330069.rc1693173833@nixpkgs.nixlore.dev>
In-Reply-To: <330069.rc1692553319@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev> <330069.rc1692553319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069#discussion_r1693173833
X-GitHub-Login: Ericson2314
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

@artemist Perhaps you were asking about mount? But I have the same question in https://github.com/NixOS/nixpkgs/pull/330069/files#r1693173119 . Ideally `fsck` and `mount` would both not have additional packages shoveled into `post*` :).
