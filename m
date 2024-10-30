From: "Grayson Head" <grayson@graysonhead.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove errant space
Date: Wed, 30 Oct 2024 03:30:04 +0000
Message-ID: <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
In-Reply-To: <352267@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267/commits/fb8fc8f68d6cf86d209bbdde67bd5a891bdf4f67
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index dbe28f9c241b..b948164ee00b 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -364,7 +364,6 @@ in
           (lib.optionalString (cfg.rConSettings != null) "--rcon-password=${cfg.rConSettings.password}")
           (lib.optionalString (cfg.rConSettings != null) "--rcon-bind=${cfg.rConSettings.bindAddress}")
           (lib.optionalString (cfg.allowedPlayers != [ ]) "--use-server-whitelist")
-
         ];
 
         # Sandboxing
