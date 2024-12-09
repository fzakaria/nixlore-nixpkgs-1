From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:48:02 +0000
Message-ID: <363597.patch.63e8eb449105@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/63e8eb44910545f8bf0d14954f621787d65421e6
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/earlyoom.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 8adc46a0c41e..5d8a741f9319 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -182,7 +182,7 @@ systemd.services.earlyoom = {
     TasksMax = 10;
     MemoryMax = 50M;
     DynamicUser = true;
-    ProtectSystem = strict;
+    ProtectSystem = "strict";
     ProtectHome = true;
     PrivateDevices = true;
     ProtectClock = true;
