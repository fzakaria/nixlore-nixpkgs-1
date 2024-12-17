From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynordpool: 0.2.2 -> 0.2.3
Date: Tue, 17 Dec 2024 07:58:54 +0000
Message-ID: <365806.patch.ccba97620d53@nixpkgs.nixlore.dev>
In-Reply-To: <365806@nixpkgs.nixlore.dev>
References: <365806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365806/commits/ccba97620d53ea761bc69f867d2669c77b49fa09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gjohansson-ST/pynordpool/compare/refs/tags/v0.2.2...v0.2.3

Changelog: https://github.com/gjohansson-ST/pynordpool/releases/tag/v0.2.3
---
 pkgs/development/python-modules/pynordpool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynordpool/default.nix b/pkgs/development/python-modules/pynordpool/default.nix
index 7a67a715d96a..3b2f0d6b51a0 100644
--- a/pkgs/development/python-modules/pynordpool/default.nix
+++ b/pkgs/development/python-modules/pynordpool/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pynordpool";
-  version = "0.2.2";
+  version = "0.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "gjohansson-ST";
     repo = "pynordpool";
     rev = "refs/tags/v${version}";
-    hash = "sha256-JoH9ROT/npBd8BTEuynsF9gbE0jJgYLFPiwFv0s9sH4=";
+    hash = "sha256-QNPq2KKUDgxf2VQ/O+/dywLY6RcHfU2RaC2sohjVmaI=";
   };
 
   build-system = [ poetry-core ];
