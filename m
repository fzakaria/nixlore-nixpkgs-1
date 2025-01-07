From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyaussiebb: 0.1.4 -> 0.1.5
Date: Tue, 07 Jan 2025 08:46:42 +0000
Message-ID: <371727.patch.6e72ba0b780a@nixpkgs.nixlore.dev>
In-Reply-To: <371727@nixpkgs.nixlore.dev>
References: <371727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371727/commits/6e72ba0b780a32f2506f980f086977a342d935c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yaleman/aussiebb/compare/refs/tags/v0.1.4...v0.1.5

Changelog: https://github.com/yaleman/pyaussiebb/blob/v0.1.5/CHANGELOG.md
---
 pkgs/development/python-modules/pyaussiebb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyaussiebb/default.nix b/pkgs/development/python-modules/pyaussiebb/default.nix
index bb2f8265efd3..78875a02e780 100644
--- a/pkgs/development/python-modules/pyaussiebb/default.nix
+++ b/pkgs/development/python-modules/pyaussiebb/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pyaussiebb";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "yaleman";
     repo = "aussiebb";
     tag = "v${version}";
-    hash = "sha256-IW2HraJbgvf0G1eRXNpnsPMWlLXi2P9DTyk+tG5Hc2U=";
+    hash = "sha256-ejaHweoRNrJJq6XGeTrENco8SPwwu6rSpGzksu0CsCY=";
   };
 
   postPatch = ''
