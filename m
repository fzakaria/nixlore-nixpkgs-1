From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nixos/userborn: fix username typo
Date: Tue, 15 Oct 2024 09:47:07 +0000
Message-ID: <348746.patch.d4e3d6a76d39@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746/commits/d4e3d6a76d39ec47ef65d1300c4921ea6692614a
X-GitHub-Login: vinylen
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
