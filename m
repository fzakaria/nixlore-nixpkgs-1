From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] xviewer: 3.4.6 -> 3.4.7
Date: Thu, 05 Dec 2024 14:28:10 +0000
Message-ID: <362092.patch.389601fa7356@nixpkgs.nixlore.dev>
In-Reply-To: <362092@nixpkgs.nixlore.dev>
References: <362092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362092/commits/389601fa73569d90b0966f32f1defea6bd87edce
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xviewer/compare/3.4.6...3.4.7
---
 pkgs/by-name/xv/xviewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index 0e04633f3c6a..7cea7ce972a9 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xviewer";
-  version = "3.4.6";
+  version = "3.4.7";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
     rev = version;
-    hash = "sha256-J1IlgHKyNGJTn1sIU3q02eTgWqyeRm2leFIhtKPIdhg=";
+    hash = "sha256-hRX+vSotjhoQ/fyFdCelr9IHZGUM8xaYHNfX2vD3nq0=";
   };
 
   nativeBuildInputs = [
