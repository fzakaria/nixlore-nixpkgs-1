From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pilkit: unstable-2022-02-17 -> 3.0
Date: Tue, 17 Oct 2023 06:58:27 +0000
Message-ID: <261583.patch.7c846eb3ca36@nixpkgs.nixlore.dev>
In-Reply-To: <261583@nixpkgs.nixlore.dev>
References: <261583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261583/commits/7c846eb3ca367dbd1995c0b71f106d2861367038
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matthewwithanm/pilkit/compare/09ffa2ad33318ae5fd3464655c14c7f01ffc2097...3.0
---
 pkgs/development/python-modules/pilkit/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pilkit/default.nix b/pkgs/development/python-modules/pilkit/default.nix
index 1b17e2411536..2ca211f75c9c 100644
--- a/pkgs/development/python-modules/pilkit/default.nix
+++ b/pkgs/development/python-modules/pilkit/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pilkit";
-  version = "unstable-2022-02-17";
+  version = "3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,11 +17,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "matthewwithanm";
     repo = pname;
-    rev = "09ffa2ad33318ae5fd3464655c14c7f01ffc2097";
-    hash = "sha256-jtnFffKr0yhSv2jBmXzPa6iP2r41MbmGukfmnvgABhk=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-NmD9PFCkz3lz4AnGoQUpkt35q0zvDVm+kx7lVDFBcHk=";
   };
 
-  buildInputs = [
+  propagatedBuildInputs = [
     pillow
   ];
 
