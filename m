From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/mpd: Add a settings option per RFC42
Date: Sat, 01 Feb 2025 17:37:45 +0000
Message-ID: <322766.rc1938313045@nixpkgs.nixlore.dev>
In-Reply-To: <322766.patch.69b1b66d63c7@nixpkgs.nixlore.dev>
References: <322766@nixpkgs.nixlore.dev> <322766.patch.69b1b66d63c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322766#discussion_r1938313045
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -1,4 +1,7 @@
>  { config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
inherit (lib) isList isAttrs isBool;
```
#208242
Probably you need to inherit even more stuff from lib.
