From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] nextcloudXXPackages.apps.recognize: use python3 rather than 311
Date: Wed, 18 Dec 2024 18:07:49 +0000
Message-ID: <366241.patch.2b8e1ae375fc@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/2b8e1ae375fc57f3fb303c73ac978777da57767c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a87aa2f91038aa1dc87363e5c51f43d1237fc1e)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index b9c8df31d8e4..8a1e83edcf30 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -3,7 +3,7 @@
   fetchurl,
   lib,
   nodejs,
-  python311,
+  python3,
   util-linux,
   ffmpeg,
 
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
     nodejs
     nodejs.pkgs.node-pre-gyp
     nodejs.pkgs.node-gyp
-    python311
+    python3
     util-linux
   ];
   buildPhase = lib.optionalString useLibTensorflow ''
