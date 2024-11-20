From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] libretro: refactor infrastructure
Date: Wed, 20 Nov 2024 18:41:32 +0000
Message-ID: <357228.rc1850813838@nixpkgs.nixlore.dev>
In-Reply-To: <357228.rc1850812589@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev> <357228.rc1850812589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228#discussion_r1850813838
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/atari800.nix b/pkgs/applications/emulators/libretro/cores/atari800.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkLibretroCore,
> +}:
> +mkLibretroCore {
> +  core = "atari800";
> +  version = "0-0-unstable-2024-10-31";

Done.

Run a `rg 0-0` to make sure that we don't have any more matches.
