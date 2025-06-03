From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pymunk: 6.11.1 -> 7.0.1
Date: Tue, 03 Jun 2025 05:01:33 +0000
Message-ID: <413485.patch.c29aadf46d5e@nixpkgs.nixlore.dev>
In-Reply-To: <413485@nixpkgs.nixlore.dev>
References: <413485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413485/commits/c29aadf46d5eee560db30dd041e328b45350a634
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
index 7e0ccf74f6c9..7153797e706f 100644
--- a/pkgs/development/python-modules/pymunk/default.nix
+++ b/pkgs/development/python-modules/pymunk/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pymunk";
-  version = "6.11.1";
+  version = "7.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GReEn2Ph9pnfIdah9dHCUK3duuJenBJPC+12UVTJTvg=";
+    hash = "sha256-lqOOgSP02J+IILQ2QPH2I9aETx+X7qCcRmDwMXgKn/g=";
   };
 
   nativeBuildInputs = [ cffi ];
