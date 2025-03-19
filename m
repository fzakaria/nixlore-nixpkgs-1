From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nwg-displays: adopt package
Date: Wed, 19 Mar 2025 13:05:34 +0000
Message-ID: <391280.patch.4723b6a7d0f6@nixpkgs.nixlore.dev>
In-Reply-To: <391280@nixpkgs.nixlore.dev>
References: <391280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391280/commits/4723b6a7d0f672c005cd6207257b736fc6135218
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-displays/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nw/nwg-displays/package.nix b/pkgs/by-name/nw/nwg-displays/package.nix
index a79a98919b75..fa7a26a5da3b 100644
--- a/pkgs/by-name/nw/nwg-displays/package.nix
+++ b/pkgs/by-name/nw/nwg-displays/package.nix
@@ -66,7 +66,7 @@ python3Packages.buildPythonApplication rec {
     description = "Output management utility for Sway and Hyprland";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ qf0xb ];
     mainProgram = "nwg-displays";
   };
 }
