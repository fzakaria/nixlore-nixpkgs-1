From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] itstool: nixfmt
Date: Fri, 13 Sep 2024 10:37:20 +0000
Message-ID: <341556.patch.9b83c793e207@nixpkgs.nixlore.dev>
In-Reply-To: <341556@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556/commits/9b83c793e2074e81343b9f965dd051f4c1a64a44
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itstool/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
index 5beb81cc28c6..56dd16ca9816 100644
--- a/pkgs/by-name/it/itstool/package.nix
+++ b/pkgs/by-name/it/itstool/package.nix
@@ -1,9 +1,10 @@
-{ stdenv
-, lib
-, fetchurl
-, buildPackages
-, python3
-, versionCheckHook
+{
+  stdenv,
+  lib,
+  fetchurl,
+  buildPackages,
+  python3,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
