From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbootxyz-efi: add maintainer
Date: Fri, 14 Feb 2025 16:24:35 +0000
Message-ID: <382090.patch.4ff952cca3e4@nixpkgs.nixlore.dev>
In-Reply-To: <382090@nixpkgs.nixlore.dev>
References: <382090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382090/commits/4ff952cca3e4c1b954e867bb587f029a98af6e15
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbootxyz-efi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netbootxyz-efi/package.nix b/pkgs/by-name/ne/netbootxyz-efi/package.nix
index bd2fc9fa09d1..63ce75a494cb 100644
--- a/pkgs/by-name/ne/netbootxyz-efi/package.nix
+++ b/pkgs/by-name/ne/netbootxyz-efi/package.nix
@@ -17,7 +17,7 @@ fetchurl {
     homepage = "https://netboot.xyz/";
     description = "Tool to boot OS installers and utilities over the network, to be run from a bootloader";
     license = licenses.asl20;
-    maintainers = [ ];
+    maintainers = with maintainers; [ pinpox ];
     platforms = platforms.linux;
   };
 }
