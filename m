From: "Jan B." <git@keksgesicht.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] tuxedo-drivers: add myself and a few others as maintainers
Date: Thu, 22 Aug 2024 22:09:49 +0000
Message-ID: <336633.patch.20ae63db781c@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633/commits/20ae63db781cab9b8ebe2597e8cfd4c87efe405a
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index d3f6cc845257..feef9de79b62 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -50,7 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
 
       Can be used with the "hardware.tuxedo-drivers" NixOS module.
     '';
-    maintainers = [ lib.maintainers.blanky0230 ];
+    maintainers = with lib.maintainers; [
+      aprl
+      blanky0230
+      keksgesicht
+      xaverdh
+    ];
     platforms = lib.platforms.linux;
   };
 })
