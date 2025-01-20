From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] mate.mate-utils: fix cross build
Date: Mon, 20 Jan 2025 13:21:09 +0000
Message-ID: <375316.patch.f99d1323108d@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316/commits/f99d1323108dfe56354e8b2146b819ac272a6be5
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/mate-utils/default.nix b/pkgs/desktops/mate/mate-utils/default.nix
index e40f2760d837..f080234f58f2 100644
--- a/pkgs/desktops/mate/mate-utils/default.nix
+++ b/pkgs/desktops/mate/mate-utils/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     gettext
     itstool
     inkscape
+    libxml2 # xmllint
     wrapGAppsHook3
   ];
 
@@ -43,7 +44,6 @@ stdenv.mkDerivation rec {
     gtk3
     libgtop
     libcanberra-gtk3
-    libxml2
     udisks2
     mate-desktop
     mate-panel
