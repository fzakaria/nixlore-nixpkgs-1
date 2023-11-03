From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python311Packages.lazr-config: 2.2.3 -> 3.0
Date: Fri, 03 Nov 2023 15:02:17 +0000
Message-ID: <265243.patch.375e6a3c1dd6@nixpkgs.nixlore.dev>
In-Reply-To: <265243@nixpkgs.nixlore.dev>
References: <265243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265243/commits/375e6a3c1dd6611fd5ea221d3a600ee8ae52db5b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.launchpad.net/lazr.config/tree/NEWS.rst?h=3.0
---
 pkgs/development/python-modules/lazr/config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazr/config.nix b/pkgs/development/python-modules/lazr/config.nix
index a27ae1f82fd4..38b0ed3e02c0 100644
--- a/pkgs/development/python-modules/lazr/config.nix
+++ b/pkgs/development/python-modules/lazr/config.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "lazr-config";
-  version = "2.2.3";
+  version = "3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "lazr.config";
     inherit version;
-    hash = "sha256-t0pz+LY+bcZzL8Hz2I4vI2WW3fCJ724XlOzgYOjPq+E=";
+    hash = "sha256-oU5PbMCa68HUCxdhWK6g7uIlLBQAO40O8LMcfFFMNkQ=";
   };
 
   nativeBuildInputs = [
