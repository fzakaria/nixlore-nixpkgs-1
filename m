From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bandwhich: nixfmt
Date: Wed, 16 Oct 2024 16:38:23 +0000
Message-ID: <349084.patch.d00c43d4161e@nixpkgs.nixlore.dev>
In-Reply-To: <349084@nixpkgs.nixlore.dev>
References: <349084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349084/commits/d00c43d4161ef17956738159450af6541f1776a2
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bandwhich/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/bandwhich/default.nix b/pkgs/tools/networking/bandwhich/default.nix
index c0a029a62f55..957f703023de 100644
--- a/pkgs/tools/networking/bandwhich/default.nix
+++ b/pkgs/tools/networking/bandwhich/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, Security, installShellFiles }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  Security,
+  installShellFiles,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "bandwhich";
@@ -58,7 +65,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/imsnif/bandwhich";
     changelog = "https://github.com/imsnif/bandwhich/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne figsoda ];
+    maintainers = with maintainers; [
+      Br1ght0ne
+      figsoda
+    ];
     platforms = platforms.unix;
     mainProgram = "bandwhich";
   };
