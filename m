From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.ena: bump 2.13.0 -> 2.13.1
Date: Sat, 30 Nov 2024 07:01:05 +0000
Message-ID: <360326.patch.fb56d1e4a7da@nixpkgs.nixlore.dev>
In-Reply-To: <360326@nixpkgs.nixlore.dev>
References: <360326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360326/commits/fb56d1e4a7dac4486eaf7b302892cabd0cbf3c2f
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 pkgs/os-specific/linux/ena/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index cd58ce9296b9..8062b2ccb5de 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -7,7 +7,7 @@
 }:
 let
   rev-prefix = "ena_linux_";
-  version = "2.13.0";
+  version = "2.13.1";
 in
 stdenv.mkDerivation {
   inherit version;
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     owner = "amzn";
     repo = "amzn-drivers";
     rev = "${rev-prefix}${version}";
-    hash = "sha256-uYWKu9M/5PcHV4WdMSi0f29S7KnQft67dgjdN0AS1d8=";
+    hash = "sha256-oFeTaulcnp9U7Zxhf08yNxpEtyxjI5QJmfITHVHDES0=";
   };
 
   hardeningDisable = [ "pic" ];
