From: "Christian Friedow" <christian.friedow@understand.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mongodb-compass: add friedow as a maintainer
Date: Thu, 26 Sep 2024 13:44:49 +0000
Message-ID: <344661.patch.32c814eae042@nixpkgs.nixlore.dev>
In-Reply-To: <344661@nixpkgs.nixlore.dev>
References: <344661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344661/commits/32c814eae0425d6cb90e12e629143dea167db4fa
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 62bab311ad55..b09fe75f6107 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -136,7 +136,10 @@ stdenv.mkDerivation {
 
   meta = {
     description = "GUI for MongoDB";
-    maintainers = with lib.maintainers; [ bryanasdev000 ];
+    maintainers = with lib.maintainers; [
+      bryanasdev000
+      friedow
+    ];
     homepage = "https://github.com/mongodb-js/compass";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.sspl;
