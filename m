From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xscreensaver: Add service module and suid wrapper patch
Date: Wed, 15 Nov 2023 20:13:58 +0000
Message-ID: <267697.rc1394743398@nixpkgs.nixlore.dev>
In-Reply-To: <267697.patch.f1eaef8226bd@nixpkgs.nixlore.dev>
References: <267697@nixpkgs.nixlore.dev> <267697.patch.f1eaef8226bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267697#discussion_r1394743398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xscreensaver.nix b/nixos/modules/services/x11/xscreensaver.nix
> @@ -0,0 +1,42 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
```

Do not use global with.
