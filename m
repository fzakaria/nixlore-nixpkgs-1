From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zf: Format with nixfmt
Date: Fri, 18 Oct 2024 22:06:00 +0000
Message-ID: <349644.patch.960dd2e2979a@nixpkgs.nixlore.dev>
In-Reply-To: <349644@nixpkgs.nixlore.dev>
References: <349644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349644/commits/960dd2e2979abb82ea11e157c5fc55f5a6f8a578
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zf/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/zf/zf/package.nix b/pkgs/by-name/zf/zf/package.nix
index c04fa13e2ca8..ee10c39dea13 100644
--- a/pkgs/by-name/zf/zf/package.nix
+++ b/pkgs/by-name/zf/zf/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, installShellFiles
-, testers
-, zig_0_13
-, callPackage
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+  zig_0_13,
+  callPackage,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/natecraddock/zf/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ dit7ya figsoda mmlb ];
+    maintainers = with lib.maintainers; [
+      dit7ya
+      figsoda
+      mmlb
+    ];
     mainProgram = "zf";
   };
 })
