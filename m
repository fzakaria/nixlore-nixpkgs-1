From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.libsysinfo: init
Date: Tue, 18 Mar 2025 14:38:02 +0000
Message-ID: <387377.rc2001211420@nixpkgs.nixlore.dev>
In-Reply-To: <387377.rc1986961421@nixpkgs.nixlore.dev>
References: <387377@nixpkgs.nixlore.dev> <387377.rc1986961421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387377#discussion_r2001211420
X-GitHub-Login: Ericson2314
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

Can we send a PR upstream (to the GitHub repo)? Seems like something that ought to happen.
