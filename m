From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Mon, 04 Dec 2023 10:52:16 +0000
Message-ID: <269726.rc1413698097@nixpkgs.nixlore.dev>
In-Reply-To: <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev> <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#discussion_r1413698097
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,248 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.flood;
> +  dataDir = "/var/lib/flood";

This should be an option.
