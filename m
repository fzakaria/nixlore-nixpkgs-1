From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Wed, 27 Mar 2024 22:52:44 +0000
Message-ID: <278981.rc1542129123@nixpkgs.nixlore.dev>
In-Reply-To: <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev> <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#discussion_r1542129123
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mollysocket.nix b/nixos/modules/services/misc/mollysocket.nix
> @@ -0,0 +1,133 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

Late to the party, but there is a consensus against top-level with statements. Should be replaced with `inherit (attrset) value` instead.
