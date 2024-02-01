From: "Nikita" <50599445+nasrally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] Update pkgs/by-name/xp/xppen/package.nix
Date: Thu, 01 Feb 2024 22:52:07 +0000
Message-ID: <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/c3c09a31e6fbca322761c20d4945b4fe8a48aa8e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/by-name/xp/xppen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
index 0f3269501ef8..36270b663869 100644
--- a/pkgs/by-name/xp/xppen/package.nix
+++ b/pkgs/by-name/xp/xppen/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
 
     substituteInPlace $out/share/applications/xppentablet.desktop \
       --replace-fail "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
-      --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
+      --replace-fail "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
   '';
 
   meta = with lib; {
