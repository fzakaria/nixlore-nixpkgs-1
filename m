From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] di: 5.0.11 -> 5.0.14
Date: Thu, 06 Mar 2025 05:38:44 +0000
Message-ID: <387500.patch.3d86f6c34068@nixpkgs.nixlore.dev>
In-Reply-To: <387500@nixpkgs.nixlore.dev>
References: <387500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387500/commits/3d86f6c34068422d90c48128eba305b4f332ab14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/di/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/di/package.nix b/pkgs/by-name/di/di/package.nix
index 70e6a5443e5a..dcfd55c68fd3 100644
--- a/pkgs/by-name/di/di/package.nix
+++ b/pkgs/by-name/di/di/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "di";
-  version = "5.0.11";
+  version = "5.0.14";
 
   src = fetchurl {
     url = "mirror://sourceforge/diskinfo-di/${pname}-${version}.tar.gz";
-    sha256 = "sha256-SZR6+nFCGmm2TsHDgU4voYgeLbdnVa+236mof7b4sH4=";
+    sha256 = "sha256-H/5UgMT7CfzaCQnIsytRnGC1cV2mF6/SQxEU1dVDKtk=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
