From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pushover-complete: 1.2.0 -> 2.0.0
Date: Fri, 30 May 2025 03:58:06 +0000
Message-ID: <412237.patch.47eb3213a591@nixpkgs.nixlore.dev>
In-Reply-To: <412237@nixpkgs.nixlore.dev>
References: <412237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412237/commits/47eb3213a5910b0f96a229e81b5d23484ce1bfa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pushover-complete/default.nix            | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pushover-complete/default.nix b/pkgs/development/python-modules/pushover-complete/default.nix
index 855be914b0c3..d6ff3d39096c 100644
--- a/pkgs/development/python-modules/pushover-complete/default.nix
+++ b/pkgs/development/python-modules/pushover-complete/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   setuptools,
   requests,
-  six,
   pytestCheckHook,
   requests-toolbelt,
   responses,
@@ -12,20 +11,19 @@
 
 buildPythonPackage rec {
   pname = "pushover-complete";
-  version = "1.2.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pushover_complete";
     inherit version;
-    hash = "sha256-v0+JgShJMEdVXJ1xZD4UCKZzgV+uOuOstPn3nWtHDJw=";
+    hash = "sha256-JPx9hNc0JoQOdnj+6A029A3wEUyzA1K6T5mrOELtIac=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     requests
-    six
   ];
 
   nativeCheckInputs = [
