From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Fri, 27 Jun 2025 08:33:03 +0000
Message-ID: <419487.rc2171222185@nixpkgs.nixlore.dev>
In-Reply-To: <419487.rc2163255020@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.rc2163255020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2171222185
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
> @@ -0,0 +1,44 @@
> +{ pkgs, lib, config, ... }:
> +let
> +  cfg = config.services.timekpr;
> +  targetBaseDir = "/var/lib/timekpr";
> +  timekprUser = "root";
> +  timekprGroup = "root";

Whatever, man. You seem like a nice guy lol

```
Please note that CLI usage follows the same security principles as graphical application - either you have to be in the timekpr group, execute it as root or use sudo to access its functionality even in CLI mode.
```
https://mjasnik.gitlab.io/timekpr-next/ - so seems like you could make a timekpr group and user, no? I mean, who cares anyway in the end...
