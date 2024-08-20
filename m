From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] minetest-mapserver: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 21:42:58 +0000
Message-ID: <336172.patch.4270da0fb8ff@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172/commits/4270da0fb8ffd9abb87608480f148d0d1551b896
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minetest-mapserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minetest-mapserver/package.nix b/pkgs/by-name/mi/minetest-mapserver/package.nix
index bc35c9598847..525918caab20 100644
--- a/pkgs/by-name/mi/minetest-mapserver/package.nix
+++ b/pkgs/by-name/mi/minetest-mapserver/package.nix
@@ -8,7 +8,7 @@ buildGoModule rec {
   version = "4.9.1";
 
   src = fetchFromGitHub {
-    owner = pname;
+    owner = "minetest-mapserver";
     repo = "mapserver";
     rev = "v${version}";
     hash = "sha256-3bL23hwJgYMPV2nSSfq9plttcx7UYvhUa6OCbKfBACY=";
@@ -19,8 +19,8 @@ buildGoModule rec {
   meta = with lib; {
     description = "Realtime mapserver for minetest";
     mainProgram = "mapserver";
-    homepage = "https://github.com/${pname}/mapserver/blob/master/readme.md";
-    changelog = "https://github.com/${pname}/mapserver/releases/tag/v${version}";
+    homepage = "https://github.com/minetest-mapserver/mapserver/blob/master/readme.md";
+    changelog = "https://github.com/minetest-mapserver/mapserver/releases/tag/v${version}";
     license = with licenses; [ mit cc-by-sa-30 ];
     platforms = platforms.all;
     maintainers = with maintainers; [ gm6k ];
