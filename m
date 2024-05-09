From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.onnxruntime: add nccl to buildInputs
Date: Thu, 09 May 2024 12:16:54 +0000
Message-ID: <310320.patch.5922ba8dbedc@nixpkgs.nixlore.dev>
In-Reply-To: <310320@nixpkgs.nixlore.dev>
References: <310320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310320/commits/5922ba8dbedcc4c4a321b5e9e0932893b6fd046c
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxruntime/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 328825698f89..567c8fb17519 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -59,6 +59,7 @@ buildPythonPackage {
     libcufft # libcufft.so.XX
     cudnn # libcudnn.soXX
     cuda_cudart # libcudart.so.XX
+    nccl #libnccl.so.2
   ]);
 
   propagatedBuildInputs = [
