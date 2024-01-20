From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] config.services.fwknopd: new service
Date: Sat, 20 Jan 2024 19:15:45 +0000
Message-ID: <281877.rc1460619975@nixpkgs.nixlore.dev>
In-Reply-To: <281877.patch.2851bd6258e0@nixpkgs.nixlore.dev>
References: <281877@nixpkgs.nixlore.dev> <281877.patch.2851bd6258e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281877#discussion_r1460619975
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fwknopd.nix b/nixos/modules/services/security/fwknopd.nix
> @@ -0,0 +1,287 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
```

Use `lib.` explicitly.
https://nix.dev/guides/best-practices.html#with-scopes
