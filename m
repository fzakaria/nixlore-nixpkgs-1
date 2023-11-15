From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs.pdf_a4.python310: 3.10.7 -> 3.12.0
Date: Wed, 15 Nov 2023 16:51:16 +0000
Message-ID: <267701.patch.504fde286b8b@nixpkgs.nixlore.dev>
In-Reply-To: <267701@nixpkgs.nixlore.dev>
References: <267701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267701/commits/504fde286b8bd291270177bf249773805898e465
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/3.10-pdf-a4.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-a4.nix b/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-a4.nix
index 1cbbf179a2e2..7b5eb365ce09 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-a4.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.10-pdf-a4.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation {
   pname = "python310-docs-pdf-a4";
-  version = "3.10.7";
+  version = "3.12.0";
 
   src = fetchurl {
-    url = "http://www.python.org/ftp/python/doc/3.10.7/python-3.10.7-docs-pdf-a4.tar.bz2";
-    sha256 = "1gvi457dsj3ywwvxysp7idkk9ndngnby1dnfh1q8f5gv3kg4093r";
+    url = "http://www.python.org/ftp/python/doc/3.12.0/python-3.12.0-docs-pdf-a4.tar.bz2";
+    sha256 = "sha256-W9WPgU9G/zuutxVqTMMVUt/cfZJC7+qgR2pImDI//I4=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python310
