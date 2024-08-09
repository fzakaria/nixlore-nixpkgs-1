From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nextcloudXXPackages.apps.recognize: use node from path
Date: Fri, 09 Aug 2024 22:18:07 +0000
Message-ID: <333545.patch.67a6a597854a@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545/commits/67a6a597854aca0526882285f5d8bfde576b00db
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index c08d348ff821..b9c8df31d8e4 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
     cd -
 
     # Test tfjs returns exit code 0
-    ${nodejs}/bin/node src/test_libtensorflow.js
+    node src/test_libtensorflow.js
     cd ..
   '';
   installPhase = ''
