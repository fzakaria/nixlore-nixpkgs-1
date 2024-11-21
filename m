From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/retroarch: fix package name in example
Date: Thu, 21 Nov 2024 21:27:59 +0000
Message-ID: <358000.patch.8c22a24f2776@nixpkgs.nixlore.dev>
In-Reply-To: <358000@nixpkgs.nixlore.dev>
References: <358000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358000/commits/8c22a24f2776dc02be58fc36408c525eeacecf18
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/retroarch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/retroarch.nix b/nixos/modules/services/x11/desktop-managers/retroarch.nix
index 3ee7b7795f6c..6d198c75d1a5 100644
--- a/nixos/modules/services/x11/desktop-managers/retroarch.nix
+++ b/nixos/modules/services/x11/desktop-managers/retroarch.nix
@@ -9,7 +9,7 @@ in {
     enable = mkEnableOption "RetroArch";
 
     package = mkPackageOption pkgs "retroarch" {
-      example = "retroarch-full";
+      example = "retroarchFull";
     };
 
     extraArgs = mkOption {
