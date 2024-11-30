From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sydbox: 3.28.3 -> 3.28.5
Date: Sat, 30 Nov 2024 10:28:16 +0000
Message-ID: <360364.patch.99ef360a8f61@nixpkgs.nixlore.dev>
In-Reply-To: <360364@nixpkgs.nixlore.dev>
References: <360364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360364/commits/99ef360a8f618aaa67584d0d60e0feec55edd34f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 6aa9f47e7699..45e3abd257c4 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sydbox";
-  version = "3.28.3";
+  version = "3.28.5";
 
   outputs = [
     "out"
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage rec {
     owner = "Sydbox";
     repo = "sydbox";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9IegNFkOWYt+jdpN0rk4S/qyD/NSPaSqmFnMmCl/3Tk=";
+    hash = "sha256-JcvjqCEnS8vEv64zbLig8ht8Til5SI6idjxznxJphEY=";
   };
 
-  cargoHash = "sha256-6/D//mkPDRW01SCLmQGWwFCClZ84aJUPhleWGVCJaKM=";
+  cargoHash = "sha256-IE4dRRJ0BqUhAM5BOxpxz9CtQZ1PSlKFzavlXK1/7SM=";
 
   nativeBuildInputs = [
     mandoc
