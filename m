From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python314: 3.14.10 -> 3.14.11
Date: Sat, 12 Dec 2026 15:19:23 +0000
Message-ID: <601400.patch.d6382c476c3d@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d6382c476c3dc20ef0578f2da164202c507b263a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151923.E5jHbWFTGdA4NSvJzYuZ00mpPok5nGmu0IREIlbMuc0@z>

https://docs.python.org/release/3.14.11/whatsnew/changelog.html

Fixes:
CVE-2026-107784, CVE-2026-113351, CVE-2026-115506, CVE-2026-115559,
CVE-2026-115791, CVE-2026-116566, CVE-2026-117610, CVE-2026-118370,
CVE-2026-119170, CVE-2026-124249, CVE-2026-124317, CVE-2026-124851,
CVE-2026-128241, CVE-2026-134703, CVE-2026-16052
---
 pkgs/development/interpreters/python/cpython/default.nix | 2 +-
 pkgs/development/interpreters/python/default.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index bf8c157aabc4..80a24733a7c4 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -397,7 +397,7 @@ stdenv.mkDerivation (finalAttrs: {
     # errors.
     ./virtualenv-permissions.patch
   ]
-  ++ optionals (pythonAtLeast "3.13" && pythonOlder "3.15") [
+  ++ optionals (pythonAtLeast "3.13" && pythonOlder "3.14") [
     ./3.13/virtualenv-permissions.patch
   ]
   ++ optionals (mimetypesSupport && pythonAtLeast "3.16") [
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 34899c3ad595..6653938d2bee 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -20,10 +20,10 @@
         sourceVersion = {
           major = "3";
           minor = "14";
-          patch = "10";
+          patch = "11";
           suffix = "";
         };
-        hash = "sha256-3kFKVxGavvUnhNiZPjQdU67WNfwrBcJgfZ+YosW3IDI=";
+        hash = "sha256-cAtlRMOdq1jc3i2TWOd6NAiZWqG/n6brURBUMv5OYzU=";
       };
     };
 
