From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] corerad: nixfmt
Date: Tue, 08 Oct 2024 13:17:22 +0000
Message-ID: <347280.patch.dc0278581562@nixpkgs.nixlore.dev>
In-Reply-To: <347280@nixpkgs.nixlore.dev>
References: <347280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347280/commits/dc0278581562cbcf8fc38e40a2c6e2887c5fa29e
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corerad/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corerad/package.nix b/pkgs/by-name/co/corerad/package.nix
index b0a65f59189c..462cd493e830 100644
--- a/pkgs/by-name/co/corerad/package.nix
+++ b/pkgs/by-name/co/corerad/package.nix
@@ -1,4 +1,10 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests, gitUpdater }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  gitUpdater,
+}:
 
 buildGoModule rec {
   pname = "corerad";
@@ -32,7 +38,10 @@ buildGoModule rec {
     homepage = "https://github.com/mdlayher/corerad";
     description = "Extensible and observable IPv6 NDP RA daemon";
     license = licenses.asl20;
-    maintainers = with maintainers; [ mdlayher jmbaur ];
+    maintainers = with maintainers; [
+      mdlayher
+      jmbaur
+    ];
     platforms = platforms.linux;
     mainProgram = "corerad";
   };
