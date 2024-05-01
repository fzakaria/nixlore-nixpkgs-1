From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.guix does not exist
Date: Wed, 01 May 2024 17:26:15 +0000
Message-ID: <308327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308327
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/576ecd43d3b864966b4423a853412d6177775e8b/nixos/modules/services/misc/guix/default.nix#L53

I am trying to add `services.guix.enable = true;` to my nixos config, but it doesn't find the option (23.11). I believe the line above should be `cfg = with lib; ...`  as later on the module checks `lib.mkIf cfg.enable` but defines the `enable` option on `options.services.guix` instead of `config.services.guix`. 

Will report back if if I get around to testing this fix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308327
