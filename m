From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix syntax
Date: Tue, 19 Mar 2024 23:32:43 +0000
Message-ID: <297293.patch.0fd754f758d4@nixpkgs.nixlore.dev>
In-Reply-To: <297293@nixpkgs.nixlore.dev>
References: <297293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297293/commits/0fd754f758d4849cffb4ad64418d1f6d27303bf8
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index f7c32fe62de9..484047a07045 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -245,7 +245,7 @@ in buildPythonPackage rec {
   USE_MKLDNN_CBLAS = setBool mklDnnSupport;
 
   # Default is 1 for Linux and Windows yet 0 for MacOS. Make them the same.
-  USE_DISTRIBUTED=1
+  USE_DISTRIBUTED = 1;
 
   # Avoid using pybind11 from git submodule
   # Also avoids pytorch exporting the headers of pybind11
