From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Fri, 03 May 2024 03:02:33 +0000
Message-ID: <302570.rc1588622682@nixpkgs.nixlore.dev>
In-Reply-To: <302570.patch.021a0ffe57d5@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.patch.021a0ffe57d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1588622682
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jotta-cli.nix b/nixos/modules/services/networking/jotta-cli.nix
> @@ -0,0 +1,43 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

https://github.com/NixOS/nixpkgs/issues/208242
