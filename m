From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alt-tab-macos: format with nixfmt-rfc-style; alt-tab-macos: add updateScript; alt-tab-macos: add maintainer donteatoreo; alt-tab-macos: remove with lib; from meta; alt-tab-macos: 6.68.0 -> 6.69.0
Date: Fri, 17 May 2024 14:41:32 +0000
Message-ID: <312038.rc1605124010@nixpkgs.nixlore.dev>
In-Reply-To: <312038.patch.4288516452e2@nixpkgs.nixlore.dev>
References: <312038@nixpkgs.nixlore.dev> <312038.patch.4288516452e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312038#discussion_r1605124010
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
> @@ -1,16 +1,18 @@
> [...]
> -, unzip
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  gitUpdater,
> +  unzip,
>  }:

Revert this, the previous style is how it's normally done in nixpkgs.
