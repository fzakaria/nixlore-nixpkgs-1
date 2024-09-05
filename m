From: "xd50more" <xd50more@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add svg support
Date: Thu, 05 Sep 2024 14:54:50 +0000
Message-ID: <339819.patch.9d323e764343@nixpkgs.nixlore.dev>
In-Reply-To: <339819@nixpkgs.nixlore.dev>
References: <339819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339819/commits/9d323e764343aaa1af45e1618ed5ee5e2b872ee6
X-GitHub-Login: xd50more
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for icons
---
 pkgs/applications/kde/dolphin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/dolphin.nix b/pkgs/applications/kde/dolphin.nix
index ad14f62d7c0f..84f10aaa82ec 100644
--- a/pkgs/applications/kde/dolphin.nix
+++ b/pkgs/applications/kde/dolphin.nix
@@ -5,7 +5,7 @@
   kcompletion, kconfig, kcoreaddons, kdbusaddons,
   kfilemetadata, ki18n, kiconthemes, kinit, kio, knewstuff, knotifications,
   kparts, ktexteditor, kwindowsystem, phonon, solid,
-  kuserfeedback, wayland, qtwayland, qtx11extras, qtimageformats
+  kuserfeedback, wayland, qtwayland, qtx11extras, qtimageformats, qtsvg
 }:
 
 mkDerivation {
@@ -26,7 +26,7 @@ mkDerivation {
     kuserfeedback
     wayland qtwayland
     qtx11extras
-    qtimageformats
+    qtimageformats qtsvg
   ];
   outputs = [ "out" "dev" ];
 }
