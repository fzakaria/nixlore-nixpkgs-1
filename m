From: "mnv" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimp: Added sha256 in string
Date: Thu, 07 Nov 2024 14:57:21 +0000
Message-ID: <354247.patch.d00cadceab5d@nixpkgs.nixlore.dev>
In-Reply-To: <354247@nixpkgs.nixlore.dev>
References: <354247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354247/commits/d00cadceab5d48c07dfde4d918b0395941efc7ab
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 6b971dda0e4a..f04f22c7e955 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -63,7 +63,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://download.gimp.org/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.xz";
-    sha256 = "b3d0b264c5e38e789faaf3417003397f3240014c59c7f417f9ca3bd39c5ffb66";
+    sha256 = "sha256-b3d0b264c5e38e789faaf3417003397f3240014c59c7f417f9ca3bd39c5ffb66";
   };
 
   patches = [
