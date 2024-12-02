From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] etlegacy-unwrapped: add more compilation flags
Date: Mon, 02 Dec 2024 11:48:12 +0000
Message-ID: <361063.patch.b7e33cda3254@nixpkgs.nixlore.dev>
In-Reply-To: <361063@nixpkgs.nixlore.dev>
References: <361063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361063/commits/b7e33cda3254bf887efc624ee1e3ecd17a929fd3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index a080a17226f0..b675fb076c2e 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -90,10 +90,19 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DCROSS_COMPILE32=0"
+    "-DCMAKE_BUILD_TYPE=Release"
     "-DBUILD_SERVER=1"
     "-DBUILD_CLIENT=1"
+    "-DBUNDLED_ZLIB=0"
+    "-DBUNDLED_CJSON=0"
     "-DBUNDLED_JPEG=0"
     "-DBUNDLED_LIBS=0"
+    "-DBUNDLED_FREETYPE=0"
+    "-DBUNDLED_OGG_VORBIS=0"
+    "-DBUNDLED_OPENAL=0"
+    "-DBUNDLED_PNG=0"
+    "-DBUNDLED_THEORA=0"
+    "-DBUNDLED_MINIZIP=0"
     "-DINSTALL_EXTRA=0"
     "-DINSTALL_OMNIBOT=0"
     "-DINSTALL_GEOIP=0"
