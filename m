From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 07:27:07 +0000
Message-ID: <315176.rc1616730924@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1616640247@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1616640247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616730924
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcasper.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcasper.nix
> @@ -0,0 +1,26 @@
> +{
> +  lib,
> +  stdenv,
> +  mkDerivation,
> +  libnv,
> +}:
> +mkDerivation {
> +  path = "lib/libcasper/libcasper";

I updated the commit message for the compat patch indicating this.
