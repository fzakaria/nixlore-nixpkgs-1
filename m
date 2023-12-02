From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmpd: init
Date: Sat, 02 Dec 2023 09:28:47 +0000
Message-ID: <271481.rc1412771569@nixpkgs.nixlore.dev>
In-Reply-To: <271481.rc1412686077@nixpkgs.nixlore.dev>
References: <271481@nixpkgs.nixlore.dev> <271481.rc1412686077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271481#discussion_r1412771569
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/snmpd.nix b/nixos/modules/services/monitoring/snmpd.nix
> @@ -0,0 +1,62 @@
> +{ pkgs, config, lib, ... }:
> +
> +with lib;

@AndersonTorres , done. Please re-review.
