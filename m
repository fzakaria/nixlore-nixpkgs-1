From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.reflex-chakra: 0.6.2 -> 0.6.3
Date: Sun, 19 Jan 2025 10:35:34 +0000
Message-ID: <375013.patch.e193d9a61e3f@nixpkgs.nixlore.dev>
In-Reply-To: <375013@nixpkgs.nixlore.dev>
References: <375013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375013/commits/e193d9a61e3f6d829ec33eb9c791f0b4a11f20c8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/reflex-dev/reflex-chakra/compare/refs/tags/v0.6.2...v0.6.3

Changelog: https://github.com/reflex-dev/reflex-chakra/releases/tag/v0.6.3
---
 pkgs/development/python-modules/reflex-chakra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reflex-chakra/default.nix b/pkgs/development/python-modules/reflex-chakra/default.nix
index 1ef521441ed6..c720d2bdc455 100644
--- a/pkgs/development/python-modules/reflex-chakra/default.nix
+++ b/pkgs/development/python-modules/reflex-chakra/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "reflex-chakra";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "reflex-dev";
     repo = "reflex-chakra";
     tag = "v${version}";
-    hash = "sha256-VMFCaJh7HA/bsOV1ONuPJCzhzpQrcppOnPIcIIpeaSs=";
+    hash = "sha256-Smkpcy6jPYTUWskZwWKkL9V545Ji/riQ8RFjJXm44qM=";
   };
 
   pythonRemoveDeps = [
