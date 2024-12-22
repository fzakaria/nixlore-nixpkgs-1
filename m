From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libnvidia-container: 1.16.2 -> 1.17.2; cleanup
Date: Sun, 22 Dec 2024 17:36:46 +0000
Message-ID: <366855.rc1895004845@nixpkgs.nixlore.dev>
In-Reply-To: <366855.patch.275c9944f177@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev> <366855.patch.275c9944f177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855#discussion_r1895004845
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  gnum4,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "nvidia-modprobe";
> +  version = "550.54.14";

https://github.com/NVIDIA/nvidia-modprobe/releases/tag/565.57.01
