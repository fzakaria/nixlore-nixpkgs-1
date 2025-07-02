From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parlatype: 4.2 -> 4.3
Date: Wed, 02 Jul 2025 07:55:55 +0000
Message-ID: <421710.patch.2c299d81e2c4@nixpkgs.nixlore.dev>
In-Reply-To: <421710@nixpkgs.nixlore.dev>
References: <421710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421710/commits/2c299d81e2c4c69a0d758e85d25bf57bb096e3fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parlatype/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parlatype/package.nix b/pkgs/by-name/pa/parlatype/package.nix
index e4b76c0e81f8..5735484bddd6 100644
--- a/pkgs/by-name/pa/parlatype/package.nix
+++ b/pkgs/by-name/pa/parlatype/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "parlatype";
-  version = "4.2";
+  version = "4.3";
 
   src = fetchFromGitHub {
     owner = "gkarsay";
     repo = "parlatype";
     rev = "v${version}";
-    sha256 = "1wi9f23zgvsa98xcxgghm53jlafnr3pan1zl4gkn0yd8b2d6avhk";
+    sha256 = "sha256-omo4npjP23bKDUvu/C7EhY58xpS/lGKV+jNMBDJfWs4=";
   };
 
   nativeBuildInputs = [
