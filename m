From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dazl: 8.0.0 -> 8.2.1
Date: Wed, 07 May 2025 20:07:08 +0000
Message-ID: <405042.patch.9409fe08604d@nixpkgs.nixlore.dev>
In-Reply-To: <405042@nixpkgs.nixlore.dev>
References: <405042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405042/commits/9409fe08604d34e679c654c132cdfebceca03338
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dazl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dazl/default.nix b/pkgs/development/python-modules/dazl/default.nix
index 8569f95a6393..7eed8c62f1c6 100644
--- a/pkgs/development/python-modules/dazl/default.nix
+++ b/pkgs/development/python-modules/dazl/default.nix
@@ -25,12 +25,12 @@
 
 buildPythonPackage rec {
   pname = "dazl";
-  version = "8.0.0";
+  version = "8.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2EXbfXNl/vNhOIKfBv18TKMPizab72LlNV7QhEf4aVs=";
+    hash = "sha256-RwLjvVRAb7B1y0Hqd0lwYiqS8qrL8MhoH92RIMPWLqQ=";
   };
 
   pythonRelaxDeps = [
