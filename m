From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 13:40:04 +0000
Message-ID: <270095.rc1405402041@nixpkgs.nixlore.dev>
In-Reply-To: <270095.patch.a45ed74aa3a2@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.patch.a45ed74aa3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405402041
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/apt.nix b/nixos/modules/programs/apt.nix
> @@ -0,0 +1,71 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
```

Do not use global `with`.
