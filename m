From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] nixos/taler: add exchangekeyupdate service
Date: Mon, 02 Jun 2025 07:39:07 +0000
Message-ID: <413157.patch.bcb55c898e0e@nixpkgs.nixlore.dev>
In-Reply-To: <413157@nixpkgs.nixlore.dev>
References: <413157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413157/commits/bcb55c898e0e7a1fce14caf288b5ce09f6ed2168
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whose role is to sync Taler exchanges' information with the merchant.

(cherry picked from commit 276fca32650d0c7cfeb13a7429af05d9f3e9c6bf)
---
 nixos/modules/services/finance/taler/merchant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/finance/taler/merchant.nix b/nixos/modules/services/finance/taler/merchant.nix
index a541ba2d5b25..72b4a2a0b3c0 100644
--- a/nixos/modules/services/finance/taler/merchant.nix
+++ b/nixos/modules/services/finance/taler/merchant.nix
@@ -17,7 +17,7 @@ let
     "webhook"
     "wirewatch"
     "depositcheck"
-    "exchange"
+    "exchangekeyupdate"
   ];
 
   configFile = config.environment.etc."taler/taler.conf".source;
