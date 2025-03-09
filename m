From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twingate: 2024.263.131851 -> 2024.353.137611
Date: Sun, 09 Mar 2025 16:46:38 +0000
Message-ID: <366345.rc1986368029@nixpkgs.nixlore.dev>
In-Reply-To: <366345.patch.fa2c57029e7b@nixpkgs.nixlore.dev>
References: <366345@nixpkgs.nixlore.dev> <366345.patch.fa2c57029e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366345#discussion_r1986368029
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -1,9 +1,4 @@
> -{
> -  config,
> -  lib,
> -  pkgs,
> -  ...
> -}:
> +{ config, lib, pkgs, ... }:

Please do not change the formatting here.
