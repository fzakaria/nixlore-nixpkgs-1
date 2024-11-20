From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] libretro: refactor infrastructure
Date: Wed, 20 Nov 2024 18:40:44 +0000
Message-ID: <357228.rc1850813033@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228#discussion_r1850813033
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/beetle-gba.nix b/pkgs/applications/emulators/libretro/cores/beetle-gba.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkLibretroCore,
> +}:
> +mkLibretroCore {
> +  core = "mednafen-gba";
> +  version = "0-0-unstable-2024-10-21";

Ops! [2]
