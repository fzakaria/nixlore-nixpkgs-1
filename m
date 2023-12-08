From: "starzation" <145975416+starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] badlion-client: add me as package maintainers
Date: Fri, 08 Dec 2023 06:30:54 +0000
Message-ID: <272828.patch.ecf82ab2ca6b@nixpkgs.nixlore.dev>
In-Reply-To: <272828@nixpkgs.nixlore.dev>
References: <272828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272828/commits/ecf82ab2ca6bc38337fc5bba5094c1b615aed49d
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/badlion-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
index 6772557a3ea5..7b60608123e2 100644
--- a/pkgs/games/badlion-client/default.nix
+++ b/pkgs/games/badlion-client/default.nix
@@ -26,7 +26,7 @@ in
       description = "The Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more";
       homepage = "https://client.badlion.net";
       license = with licenses; [ unfree ];
-      maintainers = with maintainers; [];
+      maintainers = with maintainers; [ starzation ];
       platforms = platforms.linux;
     };
   }
