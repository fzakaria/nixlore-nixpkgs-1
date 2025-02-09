From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/32] zsnes2: remove AndersonTorres from maintainers
Date: Sun, 09 Feb 2025 23:40:22 +0000
Message-ID: <380760.patch.044555ea34ed@nixpkgs.nixlore.dev>
In-Reply-To: <380760@nixpkgs.nixlore.dev>
References: <380760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380760/commits/044555ea34edc01f80b3ce6d9a70d585ae602f05
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No time to migrate it to by-name.
---
 pkgs/applications/emulators/zsnes/2.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/zsnes/2.x.nix b/pkgs/applications/emulators/zsnes/2.x.nix
index 58e537c064ee..94cb5ad8e6e0 100644
--- a/pkgs/applications/emulators/zsnes/2.x.nix
+++ b/pkgs/applications/emulators/zsnes/2.x.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/xyproto/zsnes";
     description = "Maintained fork of zsnes";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.AndersonTorres ];
+    maintainers = [ ];
     platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
   };
 })
