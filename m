From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tippecanoe: 2.75.0 -> 2.75.1
Date: Fri, 14 Feb 2025 14:46:11 +0000
Message-ID: <382073.patch.0102b4d6ca96@nixpkgs.nixlore.dev>
In-Reply-To: <382073@nixpkgs.nixlore.dev>
References: <382073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382073/commits/0102b4d6ca96a1afa2aed446ee300e8070a54a2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tippecanoe/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ti/tippecanoe/package.nix b/pkgs/by-name/ti/tippecanoe/package.nix
index 3e55a2fa7159..e298a641dc70 100644
--- a/pkgs/by-name/ti/tippecanoe/package.nix
+++ b/pkgs/by-name/ti/tippecanoe/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tippecanoe";
-  version = "2.75.0";
+  version = "2.75.1";
 
   src = fetchFromGitHub {
     owner = "felt";
     repo = "tippecanoe";
-    rev = finalAttrs.version;
-    hash = "sha256-0ayEGmIUw5jI5utp689oxlFR15TeQ1gbLJIos4AXdd4=";
+    tag = finalAttrs.version;
+    hash = "sha256-rBuk34lOrp9aW7yK0LOTRqFJg3J8IogR01kcFhgK12Y=";
   };
 
   buildInputs = [
@@ -37,12 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     version = "v${finalAttrs.version}";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Build vector tilesets from large collections of GeoJSON features";
     homepage = "https://github.com/felt/tippecanoe";
-    license = licenses.bsd2;
-    maintainers = teams.geospatial.members;
-    platforms = platforms.unix;
+    license = lib.licenses.bsd2;
+    maintainers = lib.teams.geospatial.members;
+    platforms = lib.platforms.unix;
     mainProgram = "tippecanoe";
   };
 })
