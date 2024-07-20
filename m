From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: add arianvp
Date: Sat, 20 Jul 2024 10:49:57 +0000
Message-ID: <328640.patch.62e663cc1676@nixpkgs.nixlore.dev>
In-Reply-To: <328640@nixpkgs.nixlore.dev>
References: <328640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328640/commits/62e663cc167690d0b9796f8abf92ff197ee1ab84
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

He agreed and is maintaining the AMI image as well.
---
 pkgs/os-specific/linux/ena/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 9ce71745cdcf..72bfa1a95f34 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     description = "Amazon Elastic Network Adapter (ENA) driver for Linux";
     homepage = "https://github.com/amzn/amzn-drivers";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ eelco sielicki ];
+    maintainers = with maintainers; [ eelco sielicki arianvp ];
     platforms = platforms.linux;
   };
 }
