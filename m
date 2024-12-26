From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/no/noi/package.nix
Date: Thu, 26 Dec 2024 04:50:30 +0000
Message-ID: <368250.patch.63627834cb41@nixpkgs.nixlore.dev>
In-Reply-To: <368250@nixpkgs.nixlore.dev>
References: <368250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368250/commits/63627834cb419e61a6e40fb82b91dd88f2c437b6
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/by-name/no/noi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/noi/package.nix b/pkgs/by-name/no/noi/package.nix
index 2261d39f96b3..568bc80283a4 100644
--- a/pkgs/by-name/no/noi/package.nix
+++ b/pkgs/by-name/no/noi/package.nix
@@ -33,7 +33,7 @@ appimageTools.wrapType2 {
     install -D ${appimageContents}/usr/lib/noi/resources/icons/icon.png $out/share/icons/hicolor/256x256/apps/noi.png
   '';
   meta = {
-    description = "Power Your World with AI - Explore, Extend, Empower.";
+    description = "Power Your World with AI - Explore, Extend, Empower";
     homepage = "https://noi.nofwl.com";
     maintainers = with lib.maintainers; [ darwincereska ];
     license = lib.licenses.unfree;
