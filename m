From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] flut-renamer: remove nayeko from maintainers
Date: Fri, 14 Mar 2025 22:03:29 +0000
Message-ID: <389955.patch.687cadf36f51@nixpkgs.nixlore.dev>
In-Reply-To: <389955@nixpkgs.nixlore.dev>
References: <389955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389955/commits/687cadf36f51debe63ce9a566753b79d44538ac9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flut-renamer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flut-renamer/package.nix b/pkgs/by-name/fl/flut-renamer/package.nix
index 67cccc168df5..61ffe30a009d 100644
--- a/pkgs/by-name/fl/flut-renamer/package.nix
+++ b/pkgs/by-name/fl/flut-renamer/package.nix
@@ -30,6 +30,6 @@ flutter324.buildFlutterApplication rec {
     mainProgram = "flut-renamer";
     platforms = lib.platforms.linux;
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ nayeko ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
