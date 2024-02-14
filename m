From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.24.3; nixos/stash: init
Date: Wed, 14 Feb 2024 19:59:07 +0000
Message-ID: <288428.rc1489992241@nixpkgs.nixlore.dev>
In-Reply-To: <288428.rc1488856206@nixpkgs.nixlore.dev>
References: <288428@nixpkgs.nixlore.dev> <288428.rc1488856206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288428#discussion_r1489992241
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,116 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

indeed, in recent pr's with modules I see that they use `inherit`, so I guess it makes sense to use it
