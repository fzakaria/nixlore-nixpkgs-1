From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.cpe: init at 1.2.1
Date: Fri, 05 Jul 2024 01:29:24 +0000
Message-ID: <324702.patch.0608d96fa904@nixpkgs.nixlore.dev>
In-Reply-To: <324702@nixpkgs.nixlore.dev>
References: <324702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324702/commits/0608d96fa9046025bd4aff150cab51ae3085b907
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpe/default.nix | 2 +-
 pkgs/top-level/python-packages.nix              | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
index f5393c0ef0a7..51d81d6d3da9 100644
--- a/pkgs/development/python-modules/cpe/default.nix
+++ b/pkgs/development/python-modules/cpe/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildPythonPackage, pytest, setuptools, sphinx }:
+{ lib, fetchFromGitHub, buildPythonPackage, pytest, sphinx, setuptools }:
 
 buildPythonPackage rec {
   pname = "cpe";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fab3b99fce5..ab19622f0eca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2043,6 +2043,8 @@ self: super: with self; {
 
   coqpit = callPackage ../development/python-modules/coqpit { };
 
+  cpe = callPackage ../development/python-modules/cpe { };
+
   cerberus = callPackage ../development/python-modules/cerberus { };
 
   cert-chain-resolver = callPackage ../development/python-modules/cert-chain-resolver { };
