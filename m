From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cpplint: format
Date: Thu, 10 Oct 2024 08:42:18 +0000
Message-ID: <347694.patch.af6ac5d49c92@nixpkgs.nixlore.dev>
In-Reply-To: <347694@nixpkgs.nixlore.dev>
References: <347694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347694/commits/af6ac5d49c92a670845e0c594c79e4048cc5fec0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpplint/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cpplint/package.nix b/pkgs/by-name/cp/cpplint/package.nix
index b32e1cf4e678..4189b769b83a 100644
--- a/pkgs/by-name/cp/cpplint/package.nix
+++ b/pkgs/by-name/cp/cpplint/package.nix
@@ -1,4 +1,9 @@
-{ lib, fetchpatch, python3Packages, fetchFromGitHub }:
+{
+  lib,
+  fetchpatch,
+  python3Packages,
+  fetchFromGitHub,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "cpplint";
