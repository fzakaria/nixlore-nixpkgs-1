From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soju: apply nixfmt
Date: Sat, 20 Jul 2024 10:15:16 +0000
Message-ID: <328633.patch.cf6749487656@nixpkgs.nixlore.dev>
In-Reply-To: <328633@nixpkgs.nixlore.dev>
References: <328633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328633/commits/cf6749487656f82da15c9bb3331daffe01dae324
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soju/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/soju/package.nix b/pkgs/by-name/so/soju/package.nix
index ff8a63a8af97..7dcf633ecdf8 100644
--- a/pkgs/by-name/so/soju/package.nix
+++ b/pkgs/by-name/so/soju/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildGoModule
-, fetchFromGitea
-, installShellFiles
-, scdoc
-, nixosTests
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  installShellFiles,
+  scdoc,
+  nixosTests,
 }:
 
 buildGoModule rec {
@@ -56,7 +57,11 @@ buildGoModule rec {
     homepage = "https://soju.im";
     changelog = "https://codeberg.org/emersion/soju/releases/tag/${src.rev}";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ azahi malte-v jtbx ];
+    maintainers = with maintainers; [
+      azahi
+      malte-v
+      jtbx
+    ];
     mainProgram = "sojuctl";
   };
 }
