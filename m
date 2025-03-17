From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/36] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Mon, 17 Mar 2025 13:58:03 +0000
Message-ID: <390678.patch.86acf31cf121@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/86acf31cf121e7360e5f1403c9eaba0d9f22f4ec
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 2c10690418a6..c797bf63002e 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -1,4 +1,10 @@
-{ lib, buildPythonPackage, fetchPypi, python3Packages, ... }:
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python3Packages,
+  ...
+}:
 
 buildPythonPackage rec {
   pname = "isobiscuit";
