From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chrony: remove myself as maintainer
Date: Mon, 07 Jul 2025 23:47:43 +0000
Message-ID: <423342.patch.12d25c49bda8@nixpkgs.nixlore.dev>
In-Reply-To: <423342@nixpkgs.nixlore.dev>
References: <423342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423342/commits/12d25c49bda8ad646304934c0a9029cf4fbb6780
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/chrony.nix             | 3 ---
 pkgs/by-name/ch/chrony/package.nix | 1 -
 2 files changed, 4 deletions(-)

diff --git a/nixos/tests/chrony.nix b/nixos/tests/chrony.nix
index d34836c83cd2..ddb375a40f75 100644
--- a/nixos/tests/chrony.nix
+++ b/nixos/tests/chrony.nix
@@ -1,9 +1,6 @@
-{ lib, ... }:
 {
   name = "chrony";
 
-  meta.maintainers = with lib.maintainers; [ fpletz ];
-
   nodes.machine = {
     services.chrony.enable = true;
 
diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index c772779bf757..4b95ca262320 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation rec {
         illumos
       ];
     maintainers = with lib.maintainers; [
-      fpletz
       thoughtpolice
       vifino
     ];
