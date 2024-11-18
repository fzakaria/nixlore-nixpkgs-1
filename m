From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.yapf: 0.40.2 -> 0.43.0
Date: Mon, 18 Nov 2024 16:42:16 +0000
Message-ID: <357020.patch.7ecdb3f864d9@nixpkgs.nixlore.dev>
In-Reply-To: <357020@nixpkgs.nixlore.dev>
References: <357020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357020/commits/7ecdb3f864d91304fe1e07c1987c2ee8a98c808d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/google/yapf/blob/v0.43.0/CHANGELOG.md
---
 pkgs/development/python-modules/yapf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
index 38e62c57eef8..4f954a84ad54 100644
--- a/pkgs/development/python-modules/yapf/default.nix
+++ b/pkgs/development/python-modules/yapf/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "yapf";
-  version = "0.40.2";
+  version = "0.43.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TauKXtcTTibVfBZHx0g6+z8TaHi1eQYreGyboWuUY3s=";
+    hash = "sha256-ANOqJL/t/5QgsuDV2fWrbZ1CaOcq+/Wbs/pUJ4HVIY4=";
   };
 
   build-system = [ setuptools ];
