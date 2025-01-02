From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.proto-plus: 1.24.0 -> 1.25.0
Date: Thu, 02 Jan 2025 16:11:00 +0000
Message-ID: <370291.patch.f1d64a1f2d12@nixpkgs.nixlore.dev>
In-Reply-To: <370291@nixpkgs.nixlore.dev>
References: <370291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370291/commits/f1d64a1f2d129c76ccd77c1108b5de7cea2ffbbe
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proto-plus/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/proto-plus/default.nix b/pkgs/development/python-modules/proto-plus/default.nix
index ae3cd88eeef7..564c261a8a52 100644
--- a/pkgs/development/python-modules/proto-plus/default.nix
+++ b/pkgs/development/python-modules/proto-plus/default.nix
@@ -11,13 +11,14 @@
 
 buildPythonPackage rec {
   pname = "proto-plus";
-  version = "1.24.0";
+  version = "1.25.0";
   format = "setuptools";
   disabled = !isPy3k;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-MLcqXsr+RAaw0znbNbVsQFkGTmkie4w72nRiOX+WZEU=";
+    pname = "proto_plus";
+    inherit version;
+    hash = "sha256-+7F/V/e9BaaLdwfnReJlKLCzw043jbke75ORLFSYLZE=";
   };
 
   propagatedBuildInputs = [ protobuf ];
