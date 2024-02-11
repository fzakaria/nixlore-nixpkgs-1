From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 11 Feb 2024 04:49:16 +0000
Message-ID: <274052.rc1485462641@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1485460989@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1485460989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1485462641
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,278 @@
> +{ config, lib, pkgs, utils, ... }:
> +
> +with lib;

to clarify, just removing `with lib;` here wont do, consider using `inherits` to get from `lib.*`.
a lsp may be useful here as it will show you where you are trying to use something you don't have access to.
