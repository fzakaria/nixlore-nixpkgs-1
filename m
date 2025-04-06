From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencore-amr: adjust homepage to have index-able URL
Date: Sun, 06 Apr 2025 14:33:48 +0000
Message-ID: <396569.patch.faa2390fdfe9@nixpkgs.nixlore.dev>
In-Reply-To: <396569@nixpkgs.nixlore.dev>
References: <396569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396569/commits/faa2390fdfe9d3f08a3cc36b9e5576bb59382e3b
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencore-amr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencore-amr/package.nix b/pkgs/by-name/op/opencore-amr/package.nix
index 6eef6bade0e4..159e9162ebe8 100644
--- a/pkgs/by-name/op/opencore-amr/package.nix
+++ b/pkgs/by-name/op/opencore-amr/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    homepage = "https://opencore-amr.sourceforge.io/";
+    homepage = "https://sourceforge.net/projects/opencore-amr/";
     description = "Library of OpenCORE Framework implementation of Adaptive Multi Rate Narrowband and Wideband (AMR-NB and AMR-WB) speech codec.
     Library of VisualOn implementation of Adaptive Multi Rate Wideband (AMR-WB)";
     license = lib.licenses.asl20;
