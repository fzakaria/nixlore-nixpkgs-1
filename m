From: "Jan T. Sott" <jan-torben.sott@derstandard.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nsis: 3.06.1 -> 3.11
Date: Wed, 04 Jun 2025 14:49:09 +0000
Message-ID: <413934.patch.ff870352fe47@nixpkgs.nixlore.dev>
In-Reply-To: <413934@nixpkgs.nixlore.dev>
References: <413934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413934/commits/ff870352fe4702323f356963c89fd2d292b5b2b9
X-GitHub-Login: idleberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsis/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ns/nsis/package.nix b/pkgs/by-name/ns/nsis/package.nix
index c16c9cea6bad..0476cd221768 100644
--- a/pkgs/by-name/ns/nsis/package.nix
+++ b/pkgs/by-name/ns/nsis/package.nix
@@ -11,16 +11,16 @@
 
 stdenv.mkDerivation rec {
   pname = "nsis";
-  version = "3.06.1";
+  version = "3.11";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
-    sha256 = "1w1z2m982l6j8lw8hy91c3979wbnqglcf4148f9v79vl32znhpcv";
-  };
+      url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
+      sha256 = "19e72062676ebdc67c11dc032ba80b979cdbffd3886c60b04bb442cdd401ff4b";
+    };
   srcWinDistributable = fetchzip {
-    url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}.zip";
-    sha256 = "04qm9jqbcybpwcrjlksggffdyafzwxxcaz9xhjw8w5rb95x7lw5q";
-  };
+      url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}.zip";
+      sha256 = "e574f335ab9d3ad73118f46615e5c9f2a52f3e4622ecbb7e5886badbc8601348";
+    };
 
   postUnpack = ''
     mkdir -p $out/share/nsis
