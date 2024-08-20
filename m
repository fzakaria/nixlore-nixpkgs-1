From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] pixelflasher: add samueltardieu as maintainer
Date: Tue, 20 Aug 2024 23:06:31 +0000
Message-ID: <336191.patch.88c715abebfb@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/88c715abebfbcc07e57b956c9a6a682cf8e82c7b
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index fdb48e04029d..e9874892696f 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -91,7 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Pixel™ phone flashing GUI utility with features";
     homepage = "https://github.com/badabing2005/PixelFlasher";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ cjshearer ];
+    maintainers = with lib.maintainers; [
+      cjshearer
+      samueltardieu
+    ];
     mainProgram = "pixelflasher";
     platforms = lib.platforms.all;
   };
