From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.24.3; nixos/stash: init
Date: Wed, 14 Feb 2024 19:43:02 +0000
Message-ID: <288428.rc1489976610@nixpkgs.nixlore.dev>
In-Reply-To: <288428.rc1488856206@nixpkgs.nixlore.dev>
References: <288428@nixpkgs.nixlore.dev> <288428.rc1488856206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288428#discussion_r1489976610
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,116 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

please read the attached resources to understand why this practice should be avoided.

it will remain common practice till we do something about it, lets not contribute to the issue with new modules please.

`inherits` is a much nicer solution here.
