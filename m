From: =?utf-8?q?Ng=C3=B4_Ng=E1=BB=8Dc_=C4=90=E1=BB=A9c_Huy?= <huyngo@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dictdDBs.wiktionary: update to 20240901
Date: Fri, 13 Sep 2024 03:22:37 +0000
Message-ID: <341478.patch.4261c8dbd1fb@nixpkgs.nixlore.dev>
In-Reply-To: <341478@nixpkgs.nixlore.dev>
References: <341478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341478/commits/4261c8dbd1fb67daeb0cfe2562e9a9e798dfeff5
X-GitHub-Login: Huy-Ngo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dict/wiktionary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dict/wiktionary/default.nix b/pkgs/servers/dict/wiktionary/default.nix
index 8ec15db4f319..bb3aac6f7531 100644
--- a/pkgs/servers/dict/wiktionary/default.nix
+++ b/pkgs/servers/dict/wiktionary/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dict-db-wiktionary";
-  version = "20220420";
+  version = "20240901";
 
   src = fetchurl {
     url = "https://dumps.wikimedia.org/enwiktionary/${version}/enwiktionary-${version}-pages-articles.xml.bz2";
-    sha256 = "qsha26LL2513SDtriE/0zdPX1zlnpzk1KKk+R9dSdew=";
+    sha256 = "f37e899a9091a1b01137c7b0f3d58813edf3039e9e94ae656694c88859bbe756";
   };
 
   nativeBuildInputs = [ python3 dict glibcLocales libfaketime ];
