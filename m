From: "Mihai Maruseac" <mihai.maruseac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-dotenv: 1.0.0 -> 1.0.1
Date: Mon, 26 Feb 2024 01:19:15 +0000
Message-ID: <291461.patch.730a2ebebcb2@nixpkgs.nixlore.dev>
In-Reply-To: <291461@nixpkgs.nixlore.dev>
References: <291461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291461/commits/730a2ebebcb2250642967c133dd7a5b0aba8c2ef
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating this package as the new version was released this January and a
package I want to add to nixpkgs depends on the newer version. The new version
also supports newer versions of Python.

Release notes: https://github.com/theskumar/python-dotenv/releases/tag/v1.0.1

Signed-off-by: Mihai Maruseac <mihai.maruseac@gmail.com>
---
 pkgs/development/python-modules/python-dotenv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
index b335a8a9831c..0854d354c2fe 100644
--- a/pkgs/development/python-modules/python-dotenv/default.nix
+++ b/pkgs/development/python-modules/python-dotenv/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "python-dotenv";
-  version = "1.0.0";
+  version = "1.0.1";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qN+WA0qubS1QpOvoIWMmxhw+tkg2d2UE/MpBDlk3o7o=";
+    hash = "sha256-4yTukKAj2AjxlZxGvLwERGoQztJ3eD3G7gmYfDfsEMo=";
   };
 
   propagatedBuildInputs = [ click ];
