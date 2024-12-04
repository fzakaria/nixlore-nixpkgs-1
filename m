From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fabio: 2024.4.0 -> 2024.9.0
Date: Wed, 04 Dec 2024 11:42:46 +0000
Message-ID: <361735.patch.38c44c5ffcb2@nixpkgs.nixlore.dev>
In-Reply-To: <361735@nixpkgs.nixlore.dev>
References: <361735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361735/commits/38c44c5ffcb2460ddbd540eff819ae1e2a17489e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fabio/default.nix b/pkgs/development/python-modules/fabio/default.nix
index 8692d8a3c3da..d9bfea658144 100644
--- a/pkgs/development/python-modules/fabio/default.nix
+++ b/pkgs/development/python-modules/fabio/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "fabio";
-  version = "2024.4.0";
+  version = "2024.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NPVxu4sZ7hIvrHrh1iRakraa5fj1cUnH259tTDByRNc=";
+    hash = "sha256-+HPfUfRoUxwRqufgzYihTyIfTvCUMfvFpspnse1HU1s=";
   };
 
   pythonImportsCheck = [ "fabio" ];
