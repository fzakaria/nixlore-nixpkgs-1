From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.editorconfig: 0.12.4 -> 0.17.0
Date: Mon, 30 Dec 2024 03:15:15 +0000
Message-ID: <369288.patch.f7a1f01cbc14@nixpkgs.nixlore.dev>
In-Reply-To: <369288@nixpkgs.nixlore.dev>
References: <369288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369288/commits/f7a1f01cbc14ebe3a97bea2a899c030929a2c20f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/editorconfig/editorconfig-core-py/compare/v0.12.4...v0.17.0
---
 pkgs/development/python-modules/editorconfig/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/editorconfig/default.nix b/pkgs/development/python-modules/editorconfig/default.nix
index d31b0717f09b..7de5770e67c7 100644
--- a/pkgs/development/python-modules/editorconfig/default.nix
+++ b/pkgs/development/python-modules/editorconfig/default.nix
@@ -8,18 +8,18 @@
 
 buildPythonPackage rec {
   pname = "editorconfig";
-  version = "0.12.4";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "editorconfig";
     repo = "editorconfig-core-py";
     rev = "v${version}";
-    hash = "sha256-+m674bLj6xs7MWU+8BMixEwy7/TjyES0lvCLLogTDHQ=";
+    hash = "sha256-vYuXW+Yb0GXZAwaarV4WBIJtS31+EleiddU9ibBn/hs=";
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ cmake ];
 
