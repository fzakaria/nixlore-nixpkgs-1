From: "evyatark2" <evyatark2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/mpd: Add a settings option per RFC42
Date: Mon, 31 Mar 2025 14:34:00 +0000
Message-ID: <322766.rc2021175662@nixpkgs.nixlore.dev>
In-Reply-To: <322766.rc1938313045@nixpkgs.nixlore.dev>
References: <322766@nixpkgs.nixlore.dev> <322766.rc1938313045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322766#discussion_r2021175662
X-GitHub-Login: evyatark2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -1,4 +1,7 @@
>  { config, lib, pkgs, ... }:
> +
> +with lib;

Updated
