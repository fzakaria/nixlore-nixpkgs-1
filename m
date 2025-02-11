From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wesnoth: add maintainer niklaskorz
Date: Tue, 11 Feb 2025 17:07:31 +0000
Message-ID: <381227.patch.87efe407f56d@nixpkgs.nixlore.dev>
In-Reply-To: <381227@nixpkgs.nixlore.dev>
References: <381227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381227/commits/87efe407f56d68e5e3b6102cfbdc9b9beef4a1db
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wesnoth/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index 0fce93740ab7..ed13f5807693 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -143,7 +143,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     homepage = "https://www.wesnoth.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = with lib.maintainers; [
+      abbradar
+      niklaskorz
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "wesnoth";
   };
