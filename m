From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ogdf: 2022.02 -> 2023.09
Date: Wed, 14 May 2025 12:00:02 +0000
Message-ID: <407001.patch.eb6bae152d92@nixpkgs.nixlore.dev>
In-Reply-To: <407001@nixpkgs.nixlore.dev>
References: <407001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407001/commits/eb6bae152d924aa87013a7e9dcd1155e45529177
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/ogdf/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/og/ogdf/package.nix b/pkgs/by-name/og/ogdf/package.nix
index 8fcb1db5a393..4d666933ad42 100644
--- a/pkgs/by-name/og/ogdf/package.nix
+++ b/pkgs/by-name/og/ogdf/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "ogdf";
-  version = "2022.02";
+  version = "2023.09";
 
   src = fetchFromGitHub {
     owner = "ogdf";
     repo = "ogdf";
-    rev = "dogwood-202202";
-    sha256 = "sha256-zkQ6sS0EUmiigv3T7To+tG3XbFbR3XEbFo15oQ0bWf0=";
+    tag = "elderberry-202309";
+    hash = "sha256-vnhPuMhz+pE4ExhRhjwHy4OilIkJ/kXc2LWU+9auY9k=";
   };
 
   nativeBuildInputs = [
@@ -28,12 +28,12 @@ stdenv.mkDerivation {
     "-DOGDF_WARNING_ERRORS=OFF"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Open Graph Drawing Framework/Open Graph algorithms and Data structure Framework";
     homepage = "http://www.ogdf.net";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.ianwookim ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.ianwookim ];
+    platforms = lib.platforms.all;
     longDescription = ''
       OGDF stands both for Open Graph Drawing Framework (the original name) and
       Open Graph algorithms and Data structures Framework.
