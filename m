From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oama: 0.20.1 -> 0.20.2
Date: Wed, 04 Jun 2025 14:26:05 +0000
Message-ID: <413923.patch.63d916e7cef8@nixpkgs.nixlore.dev>
In-Reply-To: <413923@nixpkgs.nixlore.dev>
References: <413923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413923/commits/63d916e7cef8a1ab99962c3b7f0c110fa631e78d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oama/generated-package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oa/oama/generated-package.nix b/pkgs/by-name/oa/oama/generated-package.nix
index e78d118a8e0b..046adf971b9a 100644
--- a/pkgs/by-name/oa/oama/generated-package.nix
+++ b/pkgs/by-name/oa/oama/generated-package.nix
@@ -4,8 +4,10 @@
   mkDerivation,
   aeson,
   base,
+  base64-bytestring,
   bytestring,
   containers,
+  cryptohash-sha256,
   directory,
   fetchgit,
   hsyslog,
@@ -18,6 +20,7 @@
   optparse-applicative,
   pretty-simple,
   process,
+  random,
   streaming-commons,
   string-qq,
   strings,
@@ -31,11 +34,11 @@
 }:
 mkDerivation {
   pname = "oama";
-  version = "0.20.1";
+  version = "0.20.2";
   src = fetchgit {
     url = "https://github.com/pdobsan/oama.git";
-    sha256 = "sha256-59tKAHL7rCZJyfraD7NnwFR5iP6784IcgH82hfsFHiA=";
-    rev = "99659a8567808b28885ed241abe4df03f37e92fc";
+    sha256 = "1zr2a77b3azdqyk6hzchhg573gwwb5h0d7x382srggm25lp3isk9";
+    rev = "bbe5a6d9f87659c8a24b6515694acf1b522a396b";
     fetchSubmodules = true;
   };
   isLibrary = true;
@@ -43,8 +46,10 @@ mkDerivation {
   libraryHaskellDepends = [
     aeson
     base
+    base64-bytestring
     bytestring
     containers
+    cryptohash-sha256
     directory
     hsyslog
     http-conduit
@@ -55,6 +60,7 @@ mkDerivation {
     optparse-applicative
     pretty-simple
     process
+    random
     streaming-commons
     string-qq
     strings
@@ -69,8 +75,10 @@ mkDerivation {
   executableHaskellDepends = [
     aeson
     base
+    base64-bytestring
     bytestring
     containers
+    cryptohash-sha256
     directory
     hsyslog
     http-conduit
@@ -81,6 +89,7 @@ mkDerivation {
     optparse-applicative
     pretty-simple
     process
+    random
     streaming-commons
     string-qq
     strings
