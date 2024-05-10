From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow: Add missing dependency
Date: Fri, 10 May 2024 16:44:31 +0000
Message-ID: <310640.patch.4cea1f2836cf@nixpkgs.nixlore.dev>
In-Reply-To: <310640@nixpkgs.nixlore.dev>
References: <310640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310640/commits/4cea1f2836cf243ed44dafd35b03c6baf87ca06e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index d311edc188ad..66dabd47633d 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -22,6 +22,7 @@
   packaging,
   setuptools,
   wheel,
+  keras,
   keras-preprocessing,
   google-pasta,
   opt-einsum,
@@ -180,6 +181,7 @@ let
     google-pasta
     grpcio
     h5py
+    keras
     keras-preprocessing
     numpy
     opt-einsum
@@ -635,6 +637,7 @@ buildPythonPackage {
     google-pasta
     grpcio
     h5py
+    keras
     keras-preprocessing
     numpy
     opt-einsum
