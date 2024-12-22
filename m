From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libnvidia-container: 1.16.2 -> 1.17.2; cleanup
Date: Sun, 22 Dec 2024 18:10:54 +0000
Message-ID: <366855.rc1895013843@nixpkgs.nixlore.dev>
In-Reply-To: <366855.rc1895004845@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev> <366855.rc1895004845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855#discussion_r1895013843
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

Agreed, hence the merge. The diffs between major versions do not look correlated, so, I'm just glad to have access to this tool.

It seems extremely likely to me that the most recent version will work for all packaged NVIDIA drivers save the legacy ones.
