From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] vengi-tools: update homepage
Date: Sun, 05 Jan 2025 18:12:07 +0000
Message-ID: <371209.patch.f2e6d6ab9cd5@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/f2e6d6ab9cd59898adbdbf3e61bd4728813a6267
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vengi-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/vengi-tools/default.nix b/pkgs/applications/graphics/vengi-tools/default.nix
index b4a99396fb97..47be62abfe35 100644
--- a/pkgs/applications/graphics/vengi-tools/default.nix
+++ b/pkgs/applications/graphics/vengi-tools/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.0.34";
 
   src = fetchFromGitHub {
-    owner = "mgerhardy";
+    owner = "vengi-voxel";
     repo = "vengi";
     rev = "v${finalAttrs.version}";
     hash = "sha256-a78Oiwln3vyzCyjNewbK1/05bnGcSixxzKIgz4oiDmA=";
@@ -114,8 +114,8 @@ stdenv.mkDerivation (finalAttrs: {
       filemanager and a command line tool to convert between several voxel
       formats.
     '';
-    homepage = "https://mgerhardy.github.io/vengi/";
-    downloadPage = "https://github.com/mgerhardy/vengi/releases";
+    homepage = "https://vengi-voxel.github.io/vengi/";
+    downloadPage = "https://github.com/vengi-voxel/vengi/releases";
     license = [
       licenses.mit
       licenses.cc-by-sa-30
