From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.libsysinfo: init
Date: Thu, 13 Mar 2025 09:51:31 +0000
Message-ID: <387377.rc1993153663@nixpkgs.nixlore.dev>
In-Reply-To: <387377.rc1986961421@nixpkgs.nixlore.dev>
References: <387377@nixpkgs.nixlore.dev> <387377.rc1986961421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387377#discussion_r1993153663
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  mkDerivation,
> +  fetchurl,
> +  fetchFromGitHub,
> +}:
> +let
> +  pcFile = fetchurl {
> +    url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/a613e66a54d54251878412b74c1e99defdac4192/devel/libsysinfo/files/libsysinfo.pc.in";

The pc file was never included in upstream. freebsd-ports just has their own copy of it.
