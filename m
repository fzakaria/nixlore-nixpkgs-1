From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molecule: 25.1.0 -> 25.2.0
Date: Sun, 16 Feb 2025 04:26:36 +0000
Message-ID: <382489.patch.0a2e7adcbb20@nixpkgs.nixlore.dev>
In-Reply-To: <382489@nixpkgs.nixlore.dev>
References: <382489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382489/commits/0a2e7adcbb207ce3c3f20c74a57ed5a68cccaaf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molecule/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index b630185f9e2b..0c5be7101c00 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "molecule";
-  version = "25.1.0";
+  version = "25.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-09M0ZGXj5M+GFNtrCD41K2XHa74F5RGvhfv0L1lQrd4=";
+    hash = "sha256-L3SjHtA6ViwMtFP+gML5WpL2Y8YQRCmBfFbLEB2QMEc=";
   };
 
   nativeBuildInputs = [
