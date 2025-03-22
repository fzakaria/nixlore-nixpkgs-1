From: "Taliyah Webb" <taliyahmail@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xdragon: license gpl3 -> gpl3Plus
Date: Sat, 22 Mar 2025 18:33:16 +0000
Message-ID: <392171.patch.f8545ffcad1f@nixpkgs.nixlore.dev>
In-Reply-To: <392171@nixpkgs.nixlore.dev>
References: <392171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392171/commits/f8545ffcad1f04b8e7a05706b1dc4a1d8720ac3f
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpl3 as license identifier is deprecated
---
 pkgs/tools/X11/xdragon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xdragon/default.nix b/pkgs/tools/X11/xdragon/default.nix
index f501d3a5380d..9af7cffc4c03 100644
--- a/pkgs/tools/X11/xdragon/default.nix
+++ b/pkgs/tools/X11/xdragon/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Simple drag-and-drop source/sink for X or Wayland (called dragon in upstream)";
     homepage = "https://github.com/mwh/dragon";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       das_j
       taliyahwebb
