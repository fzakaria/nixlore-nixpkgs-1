From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electron-cash: format
Date: Thu, 03 Oct 2024 02:36:32 +0000
Message-ID: <346047.patch.ba58eb9d0205@nixpkgs.nixlore.dev>
In-Reply-To: <346047@nixpkgs.nixlore.dev>
References: <346047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346047/commits/ba58eb9d0205453ca7e95a2602966bf21de7c9f4
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

format with nixfmt-rfc-style
---
 .../applications/misc/electron-cash/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
index 3d05b5b2b96e..a16f6749e60b 100644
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
@@ -91,7 +98,11 @@ python3Packages.buildPythonApplication rec {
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
