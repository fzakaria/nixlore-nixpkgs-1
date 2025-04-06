From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-output-monitor: 2.1.5 -> 2.1.6
Date: Sun, 06 Apr 2025 22:39:57 +0000
Message-ID: <396673.patch.a18201033c7f@nixpkgs.nixlore.dev>
In-Reply-To: <396673@nixpkgs.nixlore.dev>
References: <396673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396673/commits/a18201033c7f011b12d10a9825839f74241b192e
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-output-monitor/generated-package.nix  | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ni/nix-output-monitor/generated-package.nix b/pkgs/by-name/ni/nix-output-monitor/generated-package.nix
index aae28fd797ad..e97ec3c342b0 100644
--- a/pkgs/by-name/ni/nix-output-monitor/generated-package.nix
+++ b/pkgs/by-name/ni/nix-output-monitor/generated-package.nix
@@ -9,21 +9,21 @@
   bytestring,
   cassava,
   containers,
-  data-default,
   directory,
   extra,
   fetchzip,
+  filelock,
   filepath,
   hermes-json,
   HUnit,
   lib,
-  lock-file,
   MemoTrie,
   nix-derivation,
   optics,
   random,
   relude,
   safe,
+  safe-exceptions,
   stm,
   streamly-core,
   strict,
@@ -38,10 +38,10 @@
 }:
 mkDerivation {
   pname = "nix-output-monitor";
-  version = "2.1.5";
+  version = "2.1.6";
   src = fetchzip {
-    url = "https://code.maralorn.de/maralorn/nix-output-monitor/archive/v2.1.5.tar.gz";
-    sha256 = "01rsd2x74ainpadmyldxmjypkcc80f3caiysz9dz6vm8q2arcfbd";
+    url = "https://code.maralorn.de/maralorn/nix-output-monitor/archive/v2.1.6.tar.gz";
+    sha256 = "0v291s6lx9rxlw38a3329gc37nyl2x24blyrf9rv8lzxc1q4bz31";
   };
   isLibrary = true;
   isExecutable = true;
@@ -53,17 +53,17 @@ mkDerivation {
     bytestring
     cassava
     containers
-    data-default
     directory
     extra
+    filelock
     filepath
     hermes-json
-    lock-file
     MemoTrie
     nix-derivation
     optics
     relude
     safe
+    safe-exceptions
     stm
     streamly-core
     strict
@@ -82,17 +82,17 @@ mkDerivation {
     bytestring
     cassava
     containers
-    data-default
     directory
     extra
+    filelock
     filepath
     hermes-json
-    lock-file
     MemoTrie
     nix-derivation
     optics
     relude
     safe
+    safe-exceptions
     stm
     streamly-core
     strict
@@ -113,19 +113,19 @@ mkDerivation {
     bytestring
     cassava
     containers
-    data-default
     directory
     extra
+    filelock
     filepath
     hermes-json
     HUnit
-    lock-file
     MemoTrie
     nix-derivation
     optics
     random
     relude
     safe
+    safe-exceptions
     stm
     streamly-core
     strict
