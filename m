From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.onnxmltools: 1.12.0 -> 1.13
Date: Thu, 26 Dec 2024 06:08:25 +0000
Message-ID: <368259.patch.57b90e89385e@nixpkgs.nixlore.dev>
In-Reply-To: <368259@nixpkgs.nixlore.dev>
References: <368259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368259/commits/57b90e89385e998ad8ae13c42aa618b8f0c8be48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxmltools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/onnxmltools/default.nix b/pkgs/development/python-modules/onnxmltools/default.nix
index 656e3631a9ca..6458a8323b77 100644
--- a/pkgs/development/python-modules/onnxmltools/default.nix
+++ b/pkgs/development/python-modules/onnxmltools/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "onnxmltools";
-  version = "1.12.0";
+  version = "1.13";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "onnxmltools";
-    rev = "refs/tags/${version}";
-    hash = "sha256-/UKGo56riLnATcn7kA++QoFkkILVGYBwqRZZ+PYB1/0=";
+    tag = "v${version}";
+    hash = "sha256-uNd7N7/FgX8zaJp8ouvftwGqGqas8lZRXFmjpS+t2B4=";
   };
 
   propagatedBuildInputs = [
