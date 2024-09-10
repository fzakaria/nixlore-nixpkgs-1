From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pragtical: 3.4.2 -> 3.4.4
Date: Tue, 10 Sep 2024 16:40:45 +0000
Message-ID: <341050.patch.a8050d0d13dd@nixpkgs.nixlore.dev>
In-Reply-To: <341050@nixpkgs.nixlore.dev>
References: <341050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341050/commits/a8050d0d13dda055e1aa330e0a0950ffd2f9fecb
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pragtical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/pragtical/package.nix b/pkgs/by-name/pr/pragtical/package.nix
index 5b5ee466a16c..eb92f27d55f4 100644
--- a/pkgs/by-name/pr/pragtical/package.nix
+++ b/pkgs/by-name/pr/pragtical/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pragtical";
-  version = "3.4.2";
+  version = "3.4.4";
   pluginManagerVersion = "1.2.9";
 
   src = fetchFromGitHub {
@@ -39,12 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
           --replace-fail 'revision = head' 'revision = v${finalAttrs.pluginManagerVersion}'
 
       ${lib.getExe meson} subprojects download \
-          colors plugins ppm
+          colors widget plugins ppm
 
       find subprojects -type d -name .git -prune -execdir rm -r {} +
     '';
 
-    hash = "sha256-mYLYRyyKfjTCD8mi1KrQNLqwd8QX1wgpJtpWASQCLQU=";
+    hash = "sha256-YAIndKTqne4I+wuCrVtfkjdp1rsFF+xyBnl5WcuDyz4=";
   };
 
   nativeBuildInputs = [
