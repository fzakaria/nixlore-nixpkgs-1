From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor tailscale nginx-auth module
Date: Mon, 18 Mar 2024 23:51:55 +0000
Message-ID: <293954.rc1529473838@nixpkgs.nixlore.dev>
In-Reply-To: <293954.rc1527634291@nixpkgs.nixlore.dev>
References: <293954@nixpkgs.nixlore.dev> <293954.rc1527634291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293954#discussion_r1529473838
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-auth.nix b/nixos/modules/services/networking/tailscale-auth.nix
> @@ -0,0 +1,107 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

I've replaced this with the `inherit (lib) ...` pattern.
