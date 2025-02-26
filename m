From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dohq-artifactory: 0.10.3 -> 1.0.0
Date: Wed, 26 Feb 2025 00:36:13 +0000
Message-ID: <385133.patch.50f907b3000d@nixpkgs.nixlore.dev>
In-Reply-To: <385133@nixpkgs.nixlore.dev>
References: <385133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385133/commits/50f907b3000dcea0152ff368d5e8f31e81495473
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dohq-artifactory/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dohq-artifactory/default.nix b/pkgs/development/python-modules/dohq-artifactory/default.nix
index 458e9f3cbe75..d728ef481caf 100644
--- a/pkgs/development/python-modules/dohq-artifactory/default.nix
+++ b/pkgs/development/python-modules/dohq-artifactory/default.nix
@@ -14,17 +14,17 @@
 
 buildPythonPackage rec {
   pname = "dohq-artifactory";
-  version = "0.10.3";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "devopshq";
     repo = "artifactory";
     tag = version;
-    hash = "sha256-AlC5WtYnMrrI8yR1io84QtblndlZLsGGiicc10tpnF8=";
+    hash = "sha256-g6FozwSieurnXS76+yu/lBeL4yIWXdoyl9cUyUpMJx0=";
   };
 
-  # https://github.com/devopshq/artifactory/issues/430
-  disabled = pythonAtLeast "3.12";
+  # https://github.com/devopshq/artifactory/issues/470
+  disabled = pythonAtLeast "3.13";
 
   pyproject = true;
 
