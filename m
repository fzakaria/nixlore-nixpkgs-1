From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.wxpython: update to libsoup_3
Date: Tue, 15 Apr 2025 07:07:12 +0000
Message-ID: <398783.patch.a09ad8e2029b@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783/commits/a09ad8e2029bbc94cfe73e3ad641488ee56b9f13
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wxpython/4.2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index b830a638da9f..9edee34105d9 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -30,7 +30,7 @@
   libglvnd,
   libgbm,
   pango,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   wxGTK,
   xorgproto,
 
@@ -92,7 +92,7 @@ buildPythonPackage rec {
       libXxf86vm
       libglvnd
       libgbm
-      webkitgtk_4_0
+      webkitgtk_4_1
       xorgproto
     ];
 
