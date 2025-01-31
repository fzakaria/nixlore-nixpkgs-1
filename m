From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oils-for-unix: 0.24.0 -> 0.26.0 and new url
Date: Fri, 31 Jan 2025 05:54:30 +0000
Message-ID: <378204.patch.f2f4fc54ff49@nixpkgs.nixlore.dev>
In-Reply-To: <378204@nixpkgs.nixlore.dev>
References: <378204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378204/commits/f2f4fc54ff49b31cbbb26b3fa3223013ae9276b5
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oils-for-unix/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/oi/oils-for-unix/package.nix b/pkgs/by-name/oi/oils-for-unix/package.nix
index b90ddd8eeb33..e4833e6b6550 100644
--- a/pkgs/by-name/oi/oils-for-unix/package.nix
+++ b/pkgs/by-name/oi/oils-for-unix/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "oils-for-unix";
-  version = "0.24.0";
+  version = "0.26.0";
 
   src = fetchurl {
-    url = "https://www.oilshell.org/download/oils-for-unix-${version}.tar.gz";
-    hash = "sha256-30r+2U1TswOngs4DgMOT1g9tIZIe8qJZIrQAgordmPM=";
+    url = "https://www.oils.pub/download/oils-for-unix-${version}.tar.gz";
+    hash = "sha256-K1spWld6J2OBQgO0o0iAygMGeinuuAr0hXtgkjFNbu0=";
   };
 
   postPatch = ''
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Unix shell with JSON-compatible structured data. It's our upgrade path from bash to a better language and runtime";
-    homepage = "https://www.oilshell.org/";
+    homepage = "https://www.oils.pub/";
 
     license = lib.licenses.asl20;
 
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
       mkg20001
       melkor333
     ];
-    changelog = "https://www.oilshell.org/release/${version}/changelog.html";
+    changelog = "https://www.oils.pub/release/${version}/changelog.html";
   };
 
   passthru = {
