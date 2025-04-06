From: "JB Gosselin" <1536838+jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.okta: 2.9.10 -> 2.9.11
Date: Sun, 06 Apr 2025 17:37:20 +0000
Message-ID: <396605.patch.191fa2552f1d@nixpkgs.nixlore.dev>
In-Reply-To: <396605@nixpkgs.nixlore.dev>
References: <396605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396605/commits/191fa2552f1d20ca24202773dd242ebc4d9c24c7
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/okta/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/okta/default.nix b/pkgs/development/python-modules/okta/default.nix
index 305b2d4e3f62..e748d6f6549f 100644
--- a/pkgs/development/python-modules/okta/default.nix
+++ b/pkgs/development/python-modules/okta/default.nix
@@ -25,18 +25,16 @@
 
 buildPythonPackage rec {
   pname = "okta";
-  version = "2.9.10";
+  version = "2.9.11";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-hLdq5AlTaCZ9x/x5VL4Q673th2HnE7haAaOp5zOQdjQ=";
+    hash = "sha256-Ca+xjr1aqCX7MmEb7MXD63Dhib/8hggnudj32pjiTyw=";
   };
 
-  pythonRelaxDeps = [ "aenum" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
