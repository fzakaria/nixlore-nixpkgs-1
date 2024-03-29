From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Fri, 29 Mar 2024 12:58:38 +0000
Message-ID: <296049.rc1544475031@nixpkgs.nixlore.dev>
In-Reply-To: <296049.rc1525732986@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.rc1525732986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1544475031
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
> @@ -0,0 +1,218 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

> something wrong `with lib`?

https://nix.dev/guides/best-practices#with-attrset-expression
