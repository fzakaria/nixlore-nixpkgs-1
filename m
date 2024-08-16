From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xunit-viewer: 10.6.1 -> 10.1.1
Date: Fri, 16 Aug 2024 04:28:28 +0000
Message-ID: <335020.patch.26d2ae4a19ae@nixpkgs.nixlore.dev>
In-Reply-To: <335020@nixpkgs.nixlore.dev>
References: <335020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335020/commits/26d2ae4a19aecfbe0feff98ab72938590be05f95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xu/xunit-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xu/xunit-viewer/package.nix b/pkgs/by-name/xu/xunit-viewer/package.nix
index 7c31b82aac7b..613fd0ac9f19 100644
--- a/pkgs/by-name/xu/xunit-viewer/package.nix
+++ b/pkgs/by-name/xu/xunit-viewer/package.nix
@@ -7,7 +7,7 @@
   testers, xunit-viewer,
 }:
 let
-  version = "10.6.1";
+  version = "10.1.1";
 in
 buildNpmPackage {
   pname = "xunit-viewer";
@@ -17,10 +17,10 @@ buildNpmPackage {
     owner = "lukejpreston";
     repo = "xunit-viewer";
     rev = "v${version}";
-    hash = "sha256-n9k1Z/wofExG6k/BxtkU8M+Lo3XdCgCh8VFj9jcwL1Q=";
+    hash = "sha256-RTUzx8/fwqNvX+zRdkijRI5gr7h1kWZ268vpIdAC3pw=";
   };
 
-  npmDepsHash = "sha256-6PV0+G1gzUWUjOfwRtVeALVFFiwkCAB33yB9W0PCGfc=";
+  npmDepsHash = "sha256-ahDgrN9y3v418m5n4lA15dCqWpBDecgiafvZRzo4w2c=";
 
   passthru.updateScript = nix-update-script { };
 
