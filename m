From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imsprog: init at 1.3.2; nixos/programs/imsprog: init
Date: Tue, 27 Feb 2024 15:55:34 +0000
Message-ID: <291442.rc1504504607@nixpkgs.nixlore.dev>
In-Reply-To: <291442.patch.e817e345af7b@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev> <291442.patch.e817e345af7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442#discussion_r1504504607
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/imsprog.nix b/nixos/modules/programs/imsprog.nix
> @@ -0,0 +1,24 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
```
