From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.dlms-cosem: 24.1.0 -> 25.1.0
Date: Sat, 29 Mar 2025 08:44:10 +0000
Message-ID: <394220.patch.ad342792662e@nixpkgs.nixlore.dev>
In-Reply-To: <394220@nixpkgs.nixlore.dev>
References: <394220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394220/commits/ad342792662efa4131629fa1862a86ec6937a91a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pwitab/dlms-cosem/compare/refs/tags/24.1.0...25.1.0

Changelog: https://github.com/pwitab/dlms-cosem/blob/25.1.0/HISTORY.md
---
 pkgs/development/python-modules/dlms-cosem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dlms-cosem/default.nix b/pkgs/development/python-modules/dlms-cosem/default.nix
index cfe444813ade..8a27238765a2 100644
--- a/pkgs/development/python-modules/dlms-cosem/default.nix
+++ b/pkgs/development/python-modules/dlms-cosem/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "dlms-cosem";
-  version = "24.1.0";
+  version = "25.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "pwitab";
     repo = "dlms-cosem";
     tag = version;
-    hash = "sha256-NeTaU8i18Zb39Y2JnYzr87Ozt7Rj074xusL4xaNe0q0=";
+    hash = "sha256-ZsF+GUVG9bZNZE5daROQJIZZgqpjAkB/bFyre2oGu+E=";
   };
 
   nativeBuildInputs = [ setuptools ];
