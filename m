From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] di: 5.0.14 -> 6.0.0
Date: Sat, 29 Mar 2025 06:39:17 +0000
Message-ID: <394200.patch.a0d38f09eb90@nixpkgs.nixlore.dev>
In-Reply-To: <394200@nixpkgs.nixlore.dev>
References: <394200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394200/commits/a0d38f09eb904b3701e8788aa9c2282255ca3409
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/di/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/di/package.nix b/pkgs/by-name/di/di/package.nix
index dcfd55c68fd3..c0fb2a1ad100 100644
--- a/pkgs/by-name/di/di/package.nix
+++ b/pkgs/by-name/di/di/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "di";
-  version = "5.0.14";
+  version = "6.0.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/diskinfo-di/${pname}-${version}.tar.gz";
-    sha256 = "sha256-H/5UgMT7CfzaCQnIsytRnGC1cV2mF6/SQxEU1dVDKtk=";
+    sha256 = "sha256-e2Y+TbBEsfpJhr0Bj4J8GOlv5tH5o2cy3LsEUOf1GMs=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
