From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale-derper: init
Date: Tue, 09 Jul 2024 16:23:38 +0000
Message-ID: <306533.rc1670836319@nixpkgs.nixlore.dev>
In-Reply-To: <306533.patch.d82d6897163d@nixpkgs.nixlore.dev>
References: <306533@nixpkgs.nixlore.dev> <306533.patch.d82d6897163d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306533#discussion_r1670836319
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
> @@ -0,0 +1,114 @@
> +{ config, lib, pkgs, ... }:

Needs some nixfmt-rfc-style. :smile_cat:
