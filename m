From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flowmc: 0.4.1 -> 0.4.2
Date: Sat, 05 Apr 2025 11:24:53 +0000
Message-ID: <396298.patch.dab3a4067d83@nixpkgs.nixlore.dev>
In-Reply-To: <396298@nixpkgs.nixlore.dev>
References: <396298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396298/commits/dab3a4067d83009edae0b5d3b3498792232f6d7e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kazewong/flowMC/compare/refs/tags/flowMC-0.4.1...flowMC-0.4.2

Changelog: https://github.com/kazewong/flowMC/releases/tag/flowMC-0.4.2
---
 pkgs/development/python-modules/flowmc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flowmc/default.nix b/pkgs/development/python-modules/flowmc/default.nix
index 078106da6140..553f482162af 100644
--- a/pkgs/development/python-modules/flowmc/default.nix
+++ b/pkgs/development/python-modules/flowmc/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "flowmc";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kazewong";
     repo = "flowMC";
     tag = "flowMC-${version}";
-    hash = "sha256-ehmKXR01tT3H564ndjSwUoUuu2KmQCC6RwkB2nsk42E=";
+    hash = "sha256-Qsh5nvLdJeIx3EHACdhRE4GDdI31MHYvUDHephMs+2Y=";
   };
 
   build-system = [ hatchling ];
