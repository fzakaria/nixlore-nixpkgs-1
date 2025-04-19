From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyinstaller-hooks-contrib: 2025.2 -> 2025.3
Date: Sat, 19 Apr 2025 17:28:02 +0000
Message-ID: <400131.patch.0f332b11957f@nixpkgs.nixlore.dev>
In-Reply-To: <400131@nixpkgs.nixlore.dev>
References: <400131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400131/commits/0f332b11957f1233bfbe4c4992c0c18c64336498
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinstaller-hooks-contrib/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
index 8f0b6e4447d0..70154321b94a 100644
--- a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
+++ b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pyinstaller-hooks-contrib";
-  version = "2025.2";
+  version = "2025.3";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "pyinstaller_hooks_contrib";
     inherit version;
-    hash = "sha256-zN1BvDApD3JfPkj0o5mF0RhVr4HWFNFn4wIeMDrLkQI=";
+    hash = "sha256-rxKdpc1iGWafvaNg4pXMgiq6xVt2R9A/7GOo/PCmCM8=";
   };
 
   build-system = [ setuptools ];
