From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yggdrasil-jumper: init at 0.3.1
Date: Fri, 12 Jul 2024 19:01:58 +0000
Message-ID: <321098.rc1676351875@nixpkgs.nixlore.dev>
In-Reply-To: <321098.patch.c792934b6afd@nixpkgs.nixlore.dev>
References: <321098@nixpkgs.nixlore.dev> <321098.patch.c792934b6afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321098#discussion_r1676351875
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil-jumper.nix b/nixos/modules/services/networking/yggdrasil-jumper.nix
> @@ -0,0 +1,152 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

We try to remove instances of this. So we do not want to introduce new ones.
