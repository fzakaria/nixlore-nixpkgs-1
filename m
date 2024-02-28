From: "Jan T. Sott" <jan-torben.sott@derstandard.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nsis: 3.09 -> 3.10
Date: Wed, 28 Feb 2024 21:39:15 +0000
Message-ID: <292161.patch.b4f3179863a0@nixpkgs.nixlore.dev>
In-Reply-To: <292161@nixpkgs.nixlore.dev>
References: <292161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292161/commits/b4f3179863a0ed99acdabc0f746c210114b5f457
X-GitHub-Login: idleberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index 815833ce18c7..bcf3309fcfbf 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -10,17 +10,17 @@
 
 stdenv.mkDerivation rec {
   pname = "nsis";
-  version = "3.09";
+  version = "3.10";
 
   src =
     fetchurl {
       url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
-      sha256 = "0cd846c6e9c59068020a87bfca556d4c630f2c5d554c1098024425242ddc56e2";
+      sha256 = "11b54a6307ab46fef505b2700aaf6f62847c25aa6eebaf2ae0aab2f17f0cb297";
     };
   srcWinDistributable =
     fetchzip {
       url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}.zip";
-      sha256 = "f5dc52eef1f3884230520199bac6f36b82d643d86b003ce51bd24b05c6ba7c91";
+      sha256 = "fcdce3229717a2a148e7cda0ab5bdb667f39d8fb33ede1da8dabc336bd5ad110";
     };
 
   postUnpack = ''
