From: "binarydigitz01" <binarydigitz01@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-goblins: 0.14.0 -> 0.15.0
Date: Fri, 14 Feb 2025 13:46:31 +0000
Message-ID: <382052.patch.fa587bbf34fb@nixpkgs.nixlore.dev>
In-Reply-To: <382052@nixpkgs.nixlore.dev>
References: <382052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382052/commits/fa587bbf34fb41c8559a0461b69294bb68b1b2fe
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-goblins/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index 50168628b895..7ec9492d8d42 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -6,16 +6,17 @@
   guile-fibers,
   guile-gcrypt,
   guile-gnutls,
+  guile-websocket,
   texinfo,
   pkg-config,
 }:
 stdenv.mkDerivation rec {
   pname = "guile-goblins";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchurl {
     url = "https://spritely.institute/files/releases/guile-goblins/guile-goblins-${version}.tar.gz";
-    hash = "sha256-jR+pWk7NXvOF0CvDwa1rYg0yu5ktyq440qyRgivqHr8=";
+    hash = "sha256-H4mBn0Fe32J99pybfa7jMfxBBvmTfffbAcchujuC3bc=";
   };
 
   strictDeps = true;
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
     guile-fibers
     guile-gcrypt
     guile-gnutls
+    guile-websocket
   ];
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
