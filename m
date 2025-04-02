From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flowmc: 0.4.0 -> 0.4.1
Date: Wed, 02 Apr 2025 21:32:04 +0000
Message-ID: <395605.patch.fb07da60d8f6@nixpkgs.nixlore.dev>
In-Reply-To: <395605@nixpkgs.nixlore.dev>
References: <395605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395605/commits/fb07da60d8f622270216f7984c852c19c15cb2b4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kazewong/flowMC/compare/refs/tags/flowMC-0.4.0...flowMC-0.4.1

Changelog: https://github.com/kazewong/flowMC/releases/tag/flowMC-0.4.1
---
 pkgs/development/python-modules/flowmc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flowmc/default.nix b/pkgs/development/python-modules/flowmc/default.nix
index 1d76461f239f..078106da6140 100644
--- a/pkgs/development/python-modules/flowmc/default.nix
+++ b/pkgs/development/python-modules/flowmc/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "flowmc";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kazewong";
     repo = "flowMC";
     tag = "flowMC-${version}";
-    hash = "sha256-ambi2BMFjWAggeJ3PdlRpdKVmZeePe5LbvuKzCgNV/k=";
+    hash = "sha256-ehmKXR01tT3H564ndjSwUoUuu2KmQCC6RwkB2nsk42E=";
   };
 
   build-system = [ hatchling ];
