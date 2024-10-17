From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] python312Packages.tf2onnx: pytest-cov -> pytest-cov-stub
Date: Thu, 17 Oct 2024 16:41:01 +0000
Message-ID: <349324.patch.5391f72c5604@nixpkgs.nixlore.dev>
In-Reply-To: <349324@nixpkgs.nixlore.dev>
References: <349324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349324/commits/5391f72c5604c645ca770481027c60b2ba0e9618
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tf2onnx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tf2onnx/default.nix b/pkgs/development/python-modules/tf2onnx/default.nix
index 54a837089bc8..5049d5043775 100644
--- a/pkgs/development/python-modules/tf2onnx/default.nix
+++ b/pkgs/development/python-modules/tf2onnx/default.nix
@@ -14,7 +14,7 @@
   pytestCheckHook,
   graphviz,
   parameterized,
-  pytest-cov,
+  pytest-cov-stub,
   pyyaml,
   timeout-decorator,
   onnxruntime,
@@ -57,7 +57,7 @@ buildPythonPackage rec {
     pytestCheckHook
     graphviz
     parameterized
-    pytest-cov
+    pytest-cov-stub
     pyyaml
     timeout-decorator
     keras
