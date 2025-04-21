From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] embree2: add pbsds to maintainers
Date: Mon, 21 Apr 2025 17:29:50 +0000
Message-ID: <400578.patch.8d33ea263479@nixpkgs.nixlore.dev>
In-Reply-To: <400578@nixpkgs.nixlore.dev>
References: <400578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400578/commits/8d33ea263479e9f2c96bc1845d5382f51ddcfbd7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/embree/2.x.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/embree/2.x.nix b/pkgs/development/libraries/embree/2.x.nix
index 00f6e3caad84..7e6ea3b65a5f 100644
--- a/pkgs/development/libraries/embree/2.x.nix
+++ b/pkgs/development/libraries/embree/2.x.nix
@@ -61,7 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "High performance ray tracing kernels from Intel";
     homepage = "https://embree.github.io/";
-    maintainers = with maintainers; [ hodapp ];
+    maintainers = with maintainers; [
+      hodapp
+      pbsds
+    ];
     license = licenses.asl20;
     platforms = [ "x86_64-linux" ];
   };
