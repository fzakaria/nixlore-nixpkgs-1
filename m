From: "Jan T. Sott" <git@idleberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nsis: 3.06.1 -> 3.09
Date: Wed, 28 Feb 2024 21:39:14 +0000
Message-ID: <292161.patch.759a1e8bbf1b@nixpkgs.nixlore.dev>
In-Reply-To: <292161@nixpkgs.nixlore.dev>
References: <292161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292161/commits/759a1e8bbf1bfc1e0a1bc75cf3be1228de7e4b42
X-GitHub-Login: idleberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index e27c43135bad..815833ce18c7 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -10,17 +10,17 @@
 
 stdenv.mkDerivation rec {
   pname = "nsis";
-  version = "3.06.1";
+  version = "3.09";
 
   src =
     fetchurl {
       url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
-      sha256 = "1w1z2m982l6j8lw8hy91c3979wbnqglcf4148f9v79vl32znhpcv";
+      sha256 = "0cd846c6e9c59068020a87bfca556d4c630f2c5d554c1098024425242ddc56e2";
     };
   srcWinDistributable =
     fetchzip {
       url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}.zip";
-      sha256 = "04qm9jqbcybpwcrjlksggffdyafzwxxcaz9xhjw8w5rb95x7lw5q";
+      sha256 = "f5dc52eef1f3884230520199bac6f36b82d643d86b003ce51bd24b05c6ba7c91";
     };
 
   postUnpack = ''
