From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.cachecontrol: remove disabled
Date: Sat, 03 May 2025 14:56:31 +0000
Message-ID: <403931.patch.bc4da83c8d3d@nixpkgs.nixlore.dev>
In-Reply-To: <403931@nixpkgs.nixlore.dev>
References: <403931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403931/commits/bc4da83c8d3d15b5dc33de82f86e02caaef146e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cachecontrol/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
index f2d6a86e66af..f3b82354538c 100644
--- a/pkgs/development/python-modules/cachecontrol/default.nix
+++ b/pkgs/development/python-modules/cachecontrol/default.nix
@@ -8,7 +8,6 @@
   mock,
   msgpack,
   pytestCheckHook,
-  pythonOlder,
   redis,
   requests,
 }:
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "0.14.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
