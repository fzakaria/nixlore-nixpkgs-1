From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] libretro: refactor infrastructure
Date: Wed, 20 Nov 2024 18:38:43 +0000
Message-ID: <357228.rc1850810683@nixpkgs.nixlore.dev>
In-Reply-To: <357228.rc1850791023@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev> <357228.rc1850791023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228#discussion_r1850810683
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/beetle-supergrafx.nix b/pkgs/applications/emulators/libretro/cores/beetle-supergrafx.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkLibretroCore,
> +}:
> +mkLibretroCore {
> +  core = "mednafen-supergrafx";
> +  version = "unstable-2024-11-15";

Done.
