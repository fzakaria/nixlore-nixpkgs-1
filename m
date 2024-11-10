From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pflask: nixfmt
Date: Sun, 10 Nov 2024 08:30:20 +0000
Message-ID: <354944.patch.f92bb6938fc7@nixpkgs.nixlore.dev>
In-Reply-To: <354944@nixpkgs.nixlore.dev>
References: <354944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354944/commits/f92bb6938fc791d16c5d68a0a86aaf4e0c2ba768
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflask/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pf/pflask/package.nix b/pkgs/by-name/pf/pflask/package.nix
index 53ed1e5a342c..3ca204b709c8 100644
--- a/pkgs/by-name/pf/pflask/package.nix
+++ b/pkgs/by-name/pf/pflask/package.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, python3, wafHook }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  python3,
+  wafHook,
+}:
 
 stdenv.mkDerivation rec {
   pname = "pflask";
@@ -21,7 +28,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ python3 wafHook ];
+  nativeBuildInputs = [
+    python3
+    wafHook
+  ];
 
   postInstall = ''
     mkdir -p $out/bin
