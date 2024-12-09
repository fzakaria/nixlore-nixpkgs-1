From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:48:03 +0000
Message-ID: <363597.patch.055187426c62@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/055187426c62c632bf291969328cb23509b60ea2
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/earlyoom.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 5d8a741f9319..f932cc4be211 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -180,7 +180,7 @@ systemd.services.earlyoom = {
     OOMScoreAdjust = -100;
     Restart = "always";
     TasksMax = 10;
-    MemoryMax = 50M;
+    MemoryMax = "50M";
     DynamicUser = true;
     ProtectSystem = "strict";
     ProtectHome = true;
