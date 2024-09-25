From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tensorflow-bin: Add distutils as a dependency
Date: Wed, 25 Sep 2024 06:50:58 +0000
Message-ID: <344363.patch.30fd9f5a6dda@nixpkgs.nixlore.dev>
In-Reply-To: <344363@nixpkgs.nixlore.dev>
References: <344363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344363/commits/30fd9f5a6dda625d94ad96e685c112ee313ad009
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index c187737eeead..77f4336b99e4 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -71,6 +71,7 @@ buildPythonPackage {
   buildInputs = [ llvmPackages.openmp ];
 
   dependencies = [
+    distutils
     astunparse
     flatbuffers
     typing-extensions
