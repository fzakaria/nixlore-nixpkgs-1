From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cctag: 1.0.3 -> 1.0.4
Date: Wed, 28 May 2025 16:31:23 +0000
Message-ID: <411790.patch.1566c47d2974@nixpkgs.nixlore.dev>
In-Reply-To: <411790@nixpkgs.nixlore.dev>
References: <411790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411790/commits/1566c47d297425152930dda276a4d98626675b2a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for Boost 1.86.
---
 pkgs/development/libraries/cctag/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/cctag/default.nix b/pkgs/development/libraries/cctag/default.nix
index 557f88090405..d187d70152da 100644
--- a/pkgs/development/libraries/cctag/default.nix
+++ b/pkgs/development/libraries/cctag/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   cmake,
-  boost179,
+  boost,
   eigen,
   opencv,
   tbb,
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "cctag";
-  version = "1.0.3";
+  version = "1.0.4";
 
   outputs = [
     "lib"
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     owner = "alicevision";
     repo = "CCTag";
     rev = "v${version}";
-    hash = "sha256-foB+e7BCuUucyhN8FsI6BIT3/fsNLTjY6QmjkMWZu6A=";
+    hash = "sha256-M35KGTTmwGwXefsFWB2UKAKveUQyZBW7V8ejgOAJpXk=";
   };
 
   cmakeFlags = [
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    boost179
+    boost
     eigen
     opencv.cxxdev
   ];
