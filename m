From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] formatted
Date: Wed, 25 Dec 2024 17:02:53 +0000
Message-ID: <368162.patch.f60b8c034215@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/f60b8c0342159a6907fae865435997d6819625cb
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manager-io/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index a34fcd36308e..4e83d08e6bd6 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -64,7 +64,7 @@ appimageTools.wrapType2 {
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
-  extraPkgs = pkgs: [ 
+  extraPkgs = pkgs: [
     icu
     webkitgtk_6_0
     webkitgtk_4_0 # for older devices
