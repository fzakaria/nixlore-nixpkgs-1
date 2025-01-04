From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: bump 2.13.1 -> 2.13.2
Date: Sat, 04 Jan 2025 23:34:16 +0000
Message-ID: <371003.patch.27e6ab385cac@nixpkgs.nixlore.dev>
In-Reply-To: <371003@nixpkgs.nixlore.dev>
References: <371003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371003/commits/27e6ab385cac123b5358da86d7a95af4074928a0
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes a build failure with 6.13-rcX

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 pkgs/os-specific/linux/ena/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 8062b2ccb5de..963b683a8593 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -7,7 +7,7 @@
 }:
 let
   rev-prefix = "ena_linux_";
-  version = "2.13.1";
+  version = "2.13.2";
 in
 stdenv.mkDerivation {
   inherit version;
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     owner = "amzn";
     repo = "amzn-drivers";
     rev = "${rev-prefix}${version}";
-    hash = "sha256-oFeTaulcnp9U7Zxhf08yNxpEtyxjI5QJmfITHVHDES0=";
+    hash = "sha256-v4S23lG3DGcsLcxwl4F11UlN7xD69mg0yS4fWs89+kM=";
   };
 
   hardeningDisable = [ "pic" ];
