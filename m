From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keymapper: init module
Date: Mon, 22 Jul 2024 10:14:53 +0000
Message-ID: <328921.rc1686316396@nixpkgs.nixlore.dev>
In-Reply-To: <328921.patch.39f03953fc16@nixpkgs.nixlore.dev>
References: <328921@nixpkgs.nixlore.dev> <328921.patch.39f03953fc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328921#discussion_r1686316396
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keymapper.nix b/nixos/modules/services/hardware/keymapper.nix
> @@ -0,0 +1,242 @@
> +{ config
> +, pkgs
> +, lib
> +, ...
> +}:
> +with lib;

use `inherit (lib) mkOption types ...;` instead, see https://github.com/NixOS/nixpkgs/issues/208242
