From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.devito: 4.8.15 -> 4.8.16
Date: Thu, 01 May 2025 14:15:48 +0000
Message-ID: <403323.patch.9cad4afe55f6@nixpkgs.nixlore.dev>
In-Reply-To: <403323@nixpkgs.nixlore.dev>
References: <403323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403323/commits/9cad4afe55f6e2f1d24d203f6104918d314ecb81
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/devitocodes/devito/compare/refs/tags/v4.8.15...refs/tags/v4.8.16

Changelog: https://github.com/devitocodes/devito/releases/tag/v4.8.16
---
 pkgs/development/python-modules/devito/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
index 4275f28f8532..3503ea42f522 100644
--- a/pkgs/development/python-modules/devito/default.nix
+++ b/pkgs/development/python-modules/devito/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "devito";
-  version = "4.8.15";
+  version = "4.8.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devitocodes";
     repo = "devito";
     tag = "v${version}";
-    hash = "sha256-Eb8ndWtc8TxQGO/7BCa+gU/3SUVPaOvZQBtj7YHT3PA=";
+    hash = "sha256-yG4nJLnzIrITRMbtT/9UxDB0xvRiwnQMW13Z9HNQIq8=";
   };
 
   pythonRemoveDeps = [ "pip" ];
