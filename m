From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] electron-cash: format using nixfmt
Date: Fri, 01 Nov 2024 19:09:23 +0000
Message-ID: <352956.patch.70d4dea90541@nixpkgs.nixlore.dev>
In-Reply-To: <352956@nixpkgs.nixlore.dev>
References: <352956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352956/commits/70d4dea905410fd47f25c7ab6d2e588c1e743e77
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/electron-cash/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
index e9854ac3ef94..b58a6c6f1d2b 100644
--- a/pkgs/applications/misc/electron-cash/default.nix
+++ b/pkgs/applications/misc/electron-cash/default.nix
@@ -1,5 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, python3Packages, wrapQtAppsHook
-, secp256k1, qtwayland }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  wrapQtAppsHook,
+  secp256k1,
+  qtwayland,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "electron-cash";
@@ -94,7 +101,11 @@ python3Packages.buildPythonApplication rec {
     '';
     homepage = "https://www.electroncash.org/";
     platforms = platforms.unix;
-    maintainers = with maintainers; [ lassulus nyanloutre oxalica ];
+    maintainers = with maintainers; [
+      lassulus
+      nyanloutre
+      oxalica
+    ];
     license = licenses.mit;
   };
 }
