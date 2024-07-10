From: "Different" <github.shrubs231@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openvr-advanced-settings-steam: corrected line ending
Date: Wed, 10 Jul 2024 16:43:02 +0000
Message-ID: <326147.patch.ffe5ace4d6b3@nixpkgs.nixlore.dev>
In-Reply-To: <326147@nixpkgs.nixlore.dev>
References: <326147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326147/commits/ffe5ace4d6b390a86f5b70b49162370713043f00
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/openvr-advanced-settings-steam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/games/openvr-advanced-settings-steam/default.nix b/pkgs/tools/games/openvr-advanced-settings-steam/default.nix
index dd71765c4b00..401ae179223c 100644
--- a/pkgs/tools/games/openvr-advanced-settings-steam/default.nix
+++ b/pkgs/tools/games/openvr-advanced-settings-steam/default.nix
@@ -33,4 +33,4 @@ appimageTools.wrapType2 {
     maintainers = with maintainers; [ different ];
     platforms = [ "x86_64-linux" ];
   };
-}
\ No newline at end of file
+}
