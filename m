From: "Felix Leitz" <github@lzszt.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Add long description for deej.
Date: Fri, 22 Mar 2024 22:15:38 +0000
Message-ID: <298188.patch.bc1d3bd21206@nixpkgs.nixlore.dev>
In-Reply-To: <298188@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188/commits/bc1d3bd21206e8b09035ed023cf488c9cae2b708
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 pkgs/by-name/de/deej/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
index ff9c259d7e69..020fe56b088b 100644
--- a/pkgs/by-name/de/deej/package.nix
+++ b/pkgs/by-name/de/deej/package.nix
@@ -32,7 +32,8 @@ buildGoModule rec {
   buildInputs = [ libappindicator-gtk3 webkitgtk ];
 
   meta = with lib; {
-    description = ''
+    description = "An open-source hardware volume mixer";
+    longDescription = ''
       deej is an open-source hardware volume mixer for Windows and Linux PCs.
       It lets you use real-life sliders (like a DJ!) to seamlessly control the volumes
       of different apps (such as your music player, the game you're playing and your voice
