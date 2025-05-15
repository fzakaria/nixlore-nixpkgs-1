From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socket_wrapper: 1.4.4 -> 1.5.0
Date: Thu, 15 May 2025 00:48:02 +0000
Message-ID: <407212.patch.952a08eb965f@nixpkgs.nixlore.dev>
In-Reply-To: <407212@nixpkgs.nixlore.dev>
References: <407212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407212/commits/952a08eb965f015e5c5dbdf7f3ea29a33af1beeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socket_wrapper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/socket_wrapper/package.nix b/pkgs/by-name/so/socket_wrapper/package.nix
index 8f837edcd52c..dd40fe5f4777 100644
--- a/pkgs/by-name/so/socket_wrapper/package.nix
+++ b/pkgs/by-name/so/socket_wrapper/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "socket_wrapper";
-  version = "1.4.4";
+  version = "1.5.0";
 
   src = fetchurl {
     url = "mirror://samba/cwrap/socket_wrapper-${version}.tar.gz";
-    sha256 = "sha256-KJAALRQ3tvt//cZ8NzTxPQ4r99Y7sJfWA6n24uBdw8g=";
+    sha256 = "sha256-nDQfhsEbJzjuiFy/g7Qu5L1EW6luVxUbjt4SufVP1vc=";
   };
 
   nativeBuildInputs = [
