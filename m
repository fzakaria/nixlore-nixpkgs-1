From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.eigenpy: 3.10.2 -> 3.10.3
Date: Wed, 12 Feb 2025 14:46:52 +0000
Message-ID: <381478.patch.0905d15700ad@nixpkgs.nixlore.dev>
In-Reply-To: <381478@nixpkgs.nixlore.dev>
References: <381478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381478/commits/0905d15700ad5b91ad2453e392d4f24d92ec225e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stack-of-tasks/eigenpy/compare/refs/tags/v3.10.2...v3.10.3

Changelog: https://github.com/stack-of-tasks/eigenpy/releases/tag/v3.10.3
---
 pkgs/development/python-modules/eigenpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index dc56e8fe4fcf..93c882e51644 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "eigenpy";
-  version = "3.10.2";
+  version = "3.10.3";
   pyproject = false; # Built with cmake
 
   src = fetchFromGitHub {
     owner = "stack-of-tasks";
     repo = "eigenpy";
     tag = "v${version}";
-    hash = "sha256-MronJ6yJc+bPIVAgZyFF/VtTig3OWPhpUw9oNB9Ez+o=";
+    hash = "sha256-bO1SwBMEopJTKKLhuLQnoAs1X5RPmnyV7fbb11S2doo=";
   };
 
   outputs = [
