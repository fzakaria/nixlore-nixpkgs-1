From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysolfc: 3.2.0 -> 3.4.0
Date: Sat, 21 Jun 2025 05:36:06 +0000
Message-ID: <418634.patch.0236c1cae446@nixpkgs.nixlore.dev>
In-Reply-To: <418634@nixpkgs.nixlore.dev>
References: <418634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418634/commits/0236c1cae446357e32eedd32517a90167791600f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pysolfc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
index 38ddf835ecd4..f7c7262a414c 100644
--- a/pkgs/by-name/py/pysolfc/package.nix
+++ b/pkgs/by-name/py/pysolfc/package.nix
@@ -12,20 +12,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pysolfc";
-  version = "3.2.0";
+  version = "3.4.0";
 
   src = fetchzip {
     url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-0Thvg9sNNXkF0GJ03A4qt3yobezVtBsGT4U4Nd44Ftg=";
+    hash = "sha256-xMZaRW6NDrKfBaWEZNcvZD/OPOcpL83WLvI8vEK9NFw=";
   };
 
   cardsets = stdenv.mkDerivation rec {
     pname = "pysol-cardsets";
-    version = "3.0";
+    version = "3.1";
 
     src = fetchzip {
       url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-${version}.tar.bz2";
-      hash = "sha256-UP0dQjoZJg+iSKVOrWbkLj1KCzMWws8ZBVSBLly1a/Y=";
+      hash = "sha256-NyCnMlMZ6d5+IiyG4cVn/zlDlArLJSs0dIqZiD7Nv4M=";
     };
 
     installPhase = ''
