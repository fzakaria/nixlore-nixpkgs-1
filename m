From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fnv-hash-fast: 1.4.0 -> 1.5.0
Date: Sun, 27 Apr 2025 00:06:18 +0000
Message-ID: <402171.patch.63e89d7eed50@nixpkgs.nixlore.dev>
In-Reply-To: <402171@nixpkgs.nixlore.dev>
References: <402171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402171/commits/63e89d7eed50d292e13d03d300ab37584a9d5637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bdraco/fnv-hash-fast/blob/v1.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/fnv-hash-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fnv-hash-fast/default.nix b/pkgs/development/python-modules/fnv-hash-fast/default.nix
index f6ef01b847c4..ec767a4a1620 100644
--- a/pkgs/development/python-modules/fnv-hash-fast/default.nix
+++ b/pkgs/development/python-modules/fnv-hash-fast/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "fnv-hash-fast";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "fnv-hash-fast";
     tag = "v${version}";
-    hash = "sha256-gowKpqB3qXnqS2H+/v8fWL6kn680a8Dt5BZNNcVqT6U=";
+    hash = "sha256-yhn39QEIZQqY/6W2rhUff45tQzap9N6OPiP/Z9oEz8U=";
   };
 
   build-system = [
