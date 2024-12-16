From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skrooge: 2.31.0 -> 2.33.0
Date: Mon, 16 Dec 2024 20:31:08 +0000
Message-ID: <365685.patch.b99ec6e01912@nixpkgs.nixlore.dev>
In-Reply-To: <365685@nixpkgs.nixlore.dev>
References: <365685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365685/commits/b99ec6e0191261869deec9e7a4d7186c02182e39
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/skrooge/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/skrooge/default.nix b/pkgs/applications/office/skrooge/default.nix
index abd9c2a909b7..48caac5889eb 100644
--- a/pkgs/applications/office/skrooge/default.nix
+++ b/pkgs/applications/office/skrooge/default.nix
@@ -26,15 +26,16 @@
   kwindowsystem,
   libofx,
   shared-mime-info,
+  qtquickcontrols2,
 }:
 
 mkDerivation rec {
   pname = "skrooge";
-  version = "2.31.0";
+  version = "2.33.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/skrooge/skrooge-${version}.tar.xz";
-    hash = "sha256-S90sUKJkUwgPAGlIuyN05a5DoehTFpFOnVLMF8Ac+HI=";
+    hash = "sha256-9K4/r3I9VNdUKHi4FCo0SxR+QzewvEKGOQevRM/r9GU=";
   };
 
   nativeBuildInputs = [
@@ -65,6 +66,7 @@ mkDerivation rec {
     krunner
     kwindowsystem
     libofx
+    qtquickcontrols2
   ];
 
   # SKG_DESIGNER must be used to generate the needed library for QtDesigner.
