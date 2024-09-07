From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update package.nix
Date: Sat, 07 Sep 2024 00:04:13 +0000
Message-ID: <340223.patch.4b63e22d9de0@nixpkgs.nixlore.dev>
In-Reply-To: <340223@nixpkgs.nixlore.dev>
References: <340223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340223/commits/4b63e22d9de0f385e8e09413e19acea65e284537
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/cu/cuetsy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cuetsy/package.nix b/pkgs/by-name/cu/cuetsy/package.nix
index 76af9e48e1e0..e7afa8b140ad 100644
--- a/pkgs/by-name/cu/cuetsy/package.nix
+++ b/pkgs/by-name/cu/cuetsy/package.nix
@@ -17,11 +17,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-CDa7ZfbVQOIt24VZTy4j0Dn24nolmYa0h9zgrJ3QTeY=";
 
-  meta = with lib; {
+  meta = {
     description = "Experimental CUE->TypeScript exporter";
     homepage = "https://github.com/grafana/cuetsy";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ bryanhonof ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bryanhonof ];
     mainProgram = "cuetsy";
   };
 }
