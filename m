From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/mautrix: add eymeric as module maintainer
Date: Sun, 01 Nov 2026 14:10:11 +0000
Message-ID: <581772.patch.4f70b23566a0@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/4f70b23566a06b85b83f5bee18b0d0bdc39c43d5
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix/discord.nix  | 1 +
 nixos/modules/services/matrix/mautrix/meta.nix     | 2 +-
 nixos/modules/services/matrix/mautrix/signal.nix   | 1 +
 nixos/modules/services/matrix/mautrix/telegram.nix | 1 +
 nixos/modules/services/matrix/mautrix/whatsapp.nix | 1 +
 5 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix/discord.nix b/nixos/modules/services/matrix/mautrix/discord.nix
index 742c2484c915..1a4d3fa667fa 100644
--- a/nixos/modules/services/matrix/mautrix/discord.nix
+++ b/nixos/modules/services/matrix/mautrix/discord.nix
@@ -58,6 +58,7 @@ common.mkBridge {
     doc = ./discord.md;
     maintainers = with lib.maintainers; [
       mistyttm
+      eymeric
     ];
   };
 }
diff --git a/nixos/modules/services/matrix/mautrix/meta.nix b/nixos/modules/services/matrix/mautrix/meta.nix
index 3a608ff9405f..07761f4f6b34 100644
--- a/nixos/modules/services/matrix/mautrix/meta.nix
+++ b/nixos/modules/services/matrix/mautrix/meta.nix
@@ -243,5 +243,5 @@ in
     }
   ];
 
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.eymeric ];
 }
diff --git a/nixos/modules/services/matrix/mautrix/signal.nix b/nixos/modules/services/matrix/mautrix/signal.nix
index 6dd40d011376..00e1ee6caa57 100644
--- a/nixos/modules/services/matrix/mautrix/signal.nix
+++ b/nixos/modules/services/matrix/mautrix/signal.nix
@@ -78,6 +78,7 @@ common.mkBridge {
     maintainers = with lib.maintainers; [
       pentane
       frederictobiasc
+      eymeric
     ];
   };
 }
diff --git a/nixos/modules/services/matrix/mautrix/telegram.nix b/nixos/modules/services/matrix/mautrix/telegram.nix
index 777bdae23008..d2186ba08cc4 100644
--- a/nixos/modules/services/matrix/mautrix/telegram.nix
+++ b/nixos/modules/services/matrix/mautrix/telegram.nix
@@ -64,6 +64,7 @@ common.mkBridge {
     maintainers = with lib.maintainers; [
       euxane
       vskilet
+      eymeric
     ];
   };
 }
diff --git a/nixos/modules/services/matrix/mautrix/whatsapp.nix b/nixos/modules/services/matrix/mautrix/whatsapp.nix
index 03cd82153b1a..a26d351c77da 100644
--- a/nixos/modules/services/matrix/mautrix/whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix/whatsapp.nix
@@ -82,6 +82,7 @@ common.mkBridge {
     maintainers = with lib.maintainers; [
       pentane
       frederictobiasc
+      eymeric
     ];
   };
 }
