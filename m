From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/36] IsoBiscuit - Format the Nix file using nixfmt
Date: Mon, 17 Mar 2025 13:57:54 +0000
Message-ID: <390678.patch.078de1deeeac@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/078de1deeeac0d093a5710feae0842a508c3f0b6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/isobiscuit/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/isobiscuit/default.nix b/pkgs/tools/virtualization/isobiscuit/default.nix
index 8df2127c64b4..945add7f0da5 100644
--- a/pkgs/tools/virtualization/isobiscuit/default.nix
+++ b/pkgs/tools/virtualization/isobiscuit/default.nix
@@ -1,4 +1,9 @@
-{ lib, buildPythonPackage, fetchPypi, python3Packages }:
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python3Packages,
+}:
 
 buildPythonPackage rec {
   pname = "isobiscuit";
