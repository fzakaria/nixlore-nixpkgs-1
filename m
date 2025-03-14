From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] waydroid-helper: remove nayeko from maintainers
Date: Fri, 14 Mar 2025 22:03:32 +0000
Message-ID: <389955.patch.8bdf239179e9@nixpkgs.nixlore.dev>
In-Reply-To: <389955@nixpkgs.nixlore.dev>
References: <389955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389955/commits/8bdf239179e9ddcec2741d5bf6d6f32b1461e065
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 641890fb3713..57e8a0d3eabe 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -91,6 +91,6 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "waydroid-helper";
     platforms = lib.platforms.linux;
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ nayeko ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
