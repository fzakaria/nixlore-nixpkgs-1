From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] nitrokey: 0.2.3 -> 0.2.4
Date: Sun, 09 Feb 2025 22:26:42 +0000
Message-ID: <380742.patch.07e1494ef68b@nixpkgs.nixlore.dev>
In-Reply-To: <380742@nixpkgs.nixlore.dev>
References: <380742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380742/commits/07e1494ef68b505111843bcd343a1085cb3d1115
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build failure on master,
see https://github.com/Nitrokey/nitrokey-sdk-py/issues/60

(cherry picked from commit e171f540ea5e851abd0559abedc9bf5c063ef179)
---
 pkgs/development/python-modules/nitrokey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
index b6426fe8b1ec..6e1f0ac7d7d6 100644
--- a/pkgs/development/python-modules/nitrokey/default.nix
+++ b/pkgs/development/python-modules/nitrokey/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "nitrokey";
-  version = "0.2.3";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8Ig2LI7waU/IbUwApyFI2TwtarT5bYolgeq14SgmbEo=";
+    hash = "sha256-XDlcOfOTGgYsg5DLsy1wJd3AzuvWSvqyFSEYrDOp0Ic=";
   };
 
   disabled = pythonOlder "3.9";
