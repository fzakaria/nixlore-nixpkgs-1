From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:48:01 +0000
Message-ID: <363597.patch.a7ddb0516c50@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/a7ddb0516c50daecf76f24f0ccfacbc8f12ceb02
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/earlyoom.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 1255ca7f8dac..8adc46a0c41e 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -178,7 +178,7 @@ systemd.services.earlyoom = {
     ];
     Nice = -20;
     OOMScoreAdjust = -100;
-    Restart = always;
+    Restart = "always";
     TasksMax = 10;
     MemoryMax = 50M;
     DynamicUser = true;
