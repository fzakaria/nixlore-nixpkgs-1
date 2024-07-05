From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.cpe: init at 1.2.1
Date: Fri, 05 Jul 2024 01:29:23 +0000
Message-ID: <324702.patch.63ad8001e08f@nixpkgs.nixlore.dev>
In-Reply-To: <324702@nixpkgs.nixlore.dev>
References: <324702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324702/commits/63ad8001e08f4bf3f0a476d031fb8819b3f15dff
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpe/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
index 348585569080..f5393c0ef0a7 100644
--- a/pkgs/development/python-modules/cpe/default.nix
+++ b/pkgs/development/python-modules/cpe/default.nix
@@ -1,5 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, buildPythonPackage, pytest, pytestCheckHook
-, setuptools, python3, sphinx }:
+{ lib, fetchFromGitHub, buildPythonPackage, pytest, setuptools, sphinx }:
 
 buildPythonPackage rec {
   pname = "cpe";
