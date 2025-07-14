From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxn: 1.0-unstable-2025-07-03 -> 1.0-unstable-2025-07-12
Date: Mon, 14 Jul 2025 04:26:33 +0000
Message-ID: <424991.patch.e6727a950e8b@nixpkgs.nixlore.dev>
In-Reply-To: <424991@nixpkgs.nixlore.dev>
References: <424991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424991/commits/e6727a950e8be4d8f18587228cea5815828b8a8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ux/uxn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
index 512a9716eee4..9b72375cedc3 100644
--- a/pkgs/by-name/ux/uxn/package.nix
+++ b/pkgs/by-name/ux/uxn/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uxn";
-  version = "1.0-unstable-2025-07-03";
+  version = "1.0-unstable-2025-07-12";
 
   src = fetchFromSourcehut {
     owner = "~rabbits";
     repo = "uxn";
-    rev = "c0d36c3c4c2c81848fa95d56f78ef588a86f10eb";
-    hash = "sha256-PHox4cEftvSukHtqpOqYKRbgpx4P9GqZbr2VKs8f3Oc=";
+    rev = "0bf6fc74c42f2bdfe3c7dfcdcb5290ee72efe99c";
+    hash = "sha256-FSxU6a8+G1iGIj1PCJi7zPLYIfos8Xk7KA4NxTW6+DI=";
   };
 
   outputs = [
