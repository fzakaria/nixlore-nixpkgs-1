From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] nextcloudXXPackages.apps.recognize: use node from path
Date: Wed, 18 Dec 2024 18:07:48 +0000
Message-ID: <366241.patch.b32bd407a1ba@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/b32bd407a1ba4f2295be9833e6a60e17feabaa34
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67a6a597854aca0526882285f5d8bfde576b00db)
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
