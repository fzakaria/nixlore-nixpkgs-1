From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.types-retry: 0.9.9.4 -> 0.9.9.20241221
Date: Sat, 11 Jan 2025 09:29:34 +0000
Message-ID: <372880.patch.76d897cf1d88@nixpkgs.nixlore.dev>
In-Reply-To: <372880@nixpkgs.nixlore.dev>
References: <372880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372880/commits/76d897cf1d8806c526a2e2c79bbc1a197dac9f90
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-retry/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/types-retry/default.nix b/pkgs/development/python-modules/types-retry/default.nix
index ba1bb5b12455..04eed20ab8e5 100644
--- a/pkgs/development/python-modules/types-retry/default.nix
+++ b/pkgs/development/python-modules/types-retry/default.nix
@@ -6,12 +6,13 @@
 
 buildPythonPackage rec {
   pname = "types-retry";
-  version = "0.9.9.4";
+  version = "0.9.9.20241221";
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5HMdxoS1a4ddl0ZFmtZl07woGla1MKzfHJdzAWd5mUE=";
+    pname = "types_retry";
+    inherit version;
+    hash = "sha256-661tSVpaBKsNBtQVamZVKMO4SoRhqgGd1uXT4zwqoeA=";
   };
 
   # Modules doesn't have tests
