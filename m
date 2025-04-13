From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mpi4py: remove unnecessary __darwinAllowLocalNetworking
Date: Sun, 13 Apr 2025 14:38:59 +0000
Message-ID: <398388.patch.1419f153f2f5@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388/commits/1419f153f2f5aba28c1db7a4e27b0c3df2a7fd38
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 13b538f12fa1..05208b24abda 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -36,8 +36,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mpi4py" ];
 
-  __darwinAllowLocalNetworking = true;
-
   nativeCheckInputs = [
     pytestCheckHook
     mpiCheckPhaseHook
