From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/userborn: fix username typo
Date: Sun, 06 Oct 2024 01:40:55 +0000
Message-ID: <346773.patch.38a589083e05@nixpkgs.nixlore.dev>
In-Reply-To: <346773@nixpkgs.nixlore.dev>
References: <346773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346773/commits/38a589083e059b062f7925c2a50fc772901fe3dc
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/userborn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 07e8be34266e..bd3f2175b128 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -100,7 +100,7 @@ in
         lib.nameValuePair (toString opts.home) {
           d = {
             mode = opts.homeMode;
-            user = username;
+            user = opts.name;
             inherit (opts) group;
           };
         }
