From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python312Packages.numpy_1: add an isNumpy2 passthru attribute
Date: Fri, 30 Aug 2024 06:40:43 +0000
Message-ID: <338334.patch.3e755cd3a4ed@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/3e755cd3a4ed6e43238feab1a0db7db8f41fc105
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/1.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/numpy/1.nix b/pkgs/development/python-modules/numpy/1.nix
index f20bd095cf97..4dbcac2a8e21 100644
--- a/pkgs/development/python-modules/numpy/1.nix
+++ b/pkgs/development/python-modules/numpy/1.nix
@@ -185,6 +185,7 @@ buildPythonPackage rec {
     blas = blas.provider;
     blasImplementation = blas.implementation;
     inherit cfg;
+    isNumpy2 = false;
     tests = {
       inherit sage;
     };
