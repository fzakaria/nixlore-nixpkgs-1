From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add qf0xb as maintainer for nwg-display.
Date: Wed, 19 Mar 2025 12:44:49 +0000
Message-ID: <391273.patch.bbb983e789cf@nixpkgs.nixlore.dev>
In-Reply-To: <391273@nixpkgs.nixlore.dev>
References: <391273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391273/commits/bbb983e789cf2e68ac62c4f4c5d36f8eef9b9c14
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-displays/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nw/nwg-displays/package.nix b/pkgs/by-name/nw/nwg-displays/package.nix
index a79a98919b75..583b074567e4 100644
--- a/pkgs/by-name/nw/nwg-displays/package.nix
+++ b/pkgs/by-name/nw/nwg-displays/package.nix
@@ -66,7 +66,7 @@ python3Packages.buildPythonApplication rec {
     description = "Output management utility for Sway and Hyprland";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with maintainers; [ qf0xb ];
     mainProgram = "nwg-displays";
   };
 }
