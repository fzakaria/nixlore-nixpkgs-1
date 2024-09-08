From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.cython: add pygame-ce to passthru.tests
Date: Sun, 08 Sep 2024 19:28:07 +0000
Message-ID: <340579.patch.2bd250be2e3f@nixpkgs.nixlore.dev>
In-Reply-To: <340579@nixpkgs.nixlore.dev>
References: <340579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340579/commits/2bd250be2e3fbc5518d6fe31ba8429c47d739088
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index e65c163b4265..889ca84f6471 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -6,6 +6,7 @@
   ncurses,
   numpy,
   pkg-config,
+  pygame-ce,
   python,
   sage, # Reverse dependency
   setuptools,
@@ -79,7 +80,7 @@ buildPythonPackage rec {
     '';
 
   passthru.tests = {
-    inherit sage;
+    inherit pygame-ce sage;
   };
 
   # force regeneration of generated code in source distributions
