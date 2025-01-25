From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socket_wrapper: 1.4.3 -> 1.4.4
Date: Sat, 25 Jan 2025 13:03:11 +0000
Message-ID: <376695.patch.9ed89a0a6d1c@nixpkgs.nixlore.dev>
In-Reply-To: <376695@nixpkgs.nixlore.dev>
References: <376695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376695/commits/9ed89a0a6d1ce8019485a242ef172f42b6cb2b39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socket_wrapper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/socket_wrapper/package.nix b/pkgs/by-name/so/socket_wrapper/package.nix
index 3b80ffff7e05..8f837edcd52c 100644
--- a/pkgs/by-name/so/socket_wrapper/package.nix
+++ b/pkgs/by-name/so/socket_wrapper/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "socket_wrapper";
-  version = "1.4.3";
+  version = "1.4.4";
 
   src = fetchurl {
     url = "mirror://samba/cwrap/socket_wrapper-${version}.tar.gz";
-    sha256 = "sha256-CWz7TqucebUtss51JsVeUI8GZb/qxsS8ZqPIMh2HU1g=";
+    sha256 = "sha256-KJAALRQ3tvt//cZ8NzTxPQ4r99Y7sJfWA6n24uBdw8g=";
   };
 
   nativeBuildInputs = [
