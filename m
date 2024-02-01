From: "Nikita" <50599445+nasrally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] Update pkgs/by-name/xp/xppen/package.nix
Date: Thu, 01 Feb 2024 22:52:06 +0000
Message-ID: <285660.patch.a292022ed106@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/a292022ed106b6b385c894a553f515d501c5fdbd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/by-name/xp/xppen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
index 8fe61ccb44c3..0f3269501ef8 100644
--- a/pkgs/by-name/xp/xppen/package.nix
+++ b/pkgs/by-name/xp/xppen/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     sed -i 's#/usr/lib/pentablet#/var/lib/pentablet#g' $out/bin/PenTablet
 
     substituteInPlace $out/share/applications/xppentablet.desktop \
-      --replace "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
+      --replace-fail "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
       --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
   '';
 
