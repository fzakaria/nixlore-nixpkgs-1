From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webwormhole: unstable-2023-02-25 -> 0-unstable-2023-11-15
Date: Sat, 24 Aug 2024 05:57:28 +0000
Message-ID: <336951.patch.143cc364ea1e@nixpkgs.nixlore.dev>
In-Reply-To: <336951@nixpkgs.nixlore.dev>
References: <336951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336951/commits/143cc364ea1e88fc86036ea55113b87e84cbb6de
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/webwormhole/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/webwormhole/default.nix b/pkgs/tools/networking/webwormhole/default.nix
index 6752c862fb24..7e1fe8cbfb27 100644
--- a/pkgs/tools/networking/webwormhole/default.nix
+++ b/pkgs/tools/networking/webwormhole/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "webwormhole";
-  version = "unstable-2023-02-25";
+  version = "0-unstable-2023-11-15";
 
   src = fetchFromGitHub {
     owner = "saljam";
     repo = pname;
-    rev = "25b68f4f4c1aaa0c6c1949b60bd4ef52ec972ebb";
-    hash = "sha256-JFmfwHBa/lNGTOIIgnMFc4VMlsXtjX9v9Tn2XpdVMfA=";
+    rev = "6ceee76274ee881e828bd48c5cc15c758b9ad77c";
+    hash = "sha256-C9r6wFhP5BkIClgTQol7LyMUHXOzyrX9Pn91VqBaqFQ=";
   };
 
   vendorHash = "sha256-+7ctAm2wnjmfMd6CHXlcAUwiUMS7cH4koDAvlEUAXEg=";
