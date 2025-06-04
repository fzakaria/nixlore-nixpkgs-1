From: "Jan T. Sott" <jan-torben.sott@derstandard.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nsis: run nix fmt
Date: Wed, 04 Jun 2025 14:49:10 +0000
Message-ID: <413934.patch.ebf65fa21ab5@nixpkgs.nixlore.dev>
In-Reply-To: <413934@nixpkgs.nixlore.dev>
References: <413934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413934/commits/ebf65fa21ab523a28bf5b7f6e3a4801fbd948b2d
X-GitHub-Login: idleberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsis/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ns/nsis/package.nix b/pkgs/by-name/ns/nsis/package.nix
index 0476cd221768..88039df00db6 100644
--- a/pkgs/by-name/ns/nsis/package.nix
+++ b/pkgs/by-name/ns/nsis/package.nix
@@ -14,13 +14,13 @@ stdenv.mkDerivation rec {
   version = "3.11";
 
   src = fetchurl {
-      url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
-      sha256 = "19e72062676ebdc67c11dc032ba80b979cdbffd3886c60b04bb442cdd401ff4b";
-    };
+    url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
+    sha256 = "19e72062676ebdc67c11dc032ba80b979cdbffd3886c60b04bb442cdd401ff4b";
+  };
   srcWinDistributable = fetchzip {
-      url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}.zip";
-      sha256 = "e574f335ab9d3ad73118f46615e5c9f2a52f3e4622ecbb7e5886badbc8601348";
-    };
+    url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}.zip";
+    sha256 = "e574f335ab9d3ad73118f46615e5c9f2a52f3e4622ecbb7e5886badbc8601348";
+  };
 
   postUnpack = ''
     mkdir -p $out/share/nsis
