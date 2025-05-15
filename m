From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Thu, 15 May 2025 21:47:38 +0000
Message-ID: <407034.rc2092004877@nixpkgs.nixlore.dev>
In-Reply-To: <407034.rc2091898743@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.rc2091898743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2092004877
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -0,0 +1,471 @@
> +{
> +  config,
> +  lib,
> +  pkgs,

All set! I left the `pkgs` reference in  the `mkPackageOption` calls-- I assume that's Ok since it's just an argument, right?
ex:
``` nix
package = mkPackageOption pkgs "drupal" { };
```
