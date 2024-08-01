From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Thu, 01 Aug 2024 14:08:36 +0000
Message-ID: <331524.rc1700271851@nixpkgs.nixlore.dev>
In-Reply-To: <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1700271851
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -0,0 +1,58 @@
> +{ config, lib, pkgs, ... }:

You might want to add the module to `nixos/modules/module-list.nix` :)
