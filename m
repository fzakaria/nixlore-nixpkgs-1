From: "Karun Sandhu" <129101708+MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] send: add MrSom3body as maintainer
Date: Sat, 26 Apr 2025 18:47:10 +0000
Message-ID: <402098.patch.5cf6778925a8@nixpkgs.nixlore.dev>
In-Reply-To: <402098@nixpkgs.nixlore.dev>
References: <402098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402098/commits/5cf6778925a8bd8628590097b1b519d0dd90674e
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/send.nix             | 11 +++++++++--
 pkgs/by-name/se/send/package.nix |  5 ++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/send.nix b/nixos/tests/send.nix
index b02f083fef9f..fb0021ce0b78 100644
--- a/nixos/tests/send.nix
+++ b/nixos/tests/send.nix
@@ -1,9 +1,16 @@
-{ lib, pkgs, ... }:
+{
+  lib,
+  pkgs,
+  ...
+}:
 {
   name = "send";
 
   meta = {
-    maintainers = with lib.maintainers; [ moraxyc ];
+    maintainers = with lib.maintainers; [
+      moraxyc
+      MrSom3body
+    ];
   };
 
   nodes.machine =
diff --git a/pkgs/by-name/se/send/package.nix b/pkgs/by-name/se/send/package.nix
index b9d9298af3d5..9f03884c70db 100644
--- a/pkgs/by-name/se/send/package.nix
+++ b/pkgs/by-name/se/send/package.nix
@@ -52,7 +52,10 @@ buildNpmPackage rec {
     changelog = "https://github.com/timvisee/send/releases/tag/v${version}";
     homepage = "https://github.com/timvisee/send";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ moraxyc ];
+    maintainers = with lib.maintainers; [
+      moraxyc
+      MrSom3body
+    ];
     mainProgram = "send";
   };
 }
