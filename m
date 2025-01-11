From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] s
Date: Sat, 11 Jan 2025 17:30:48 +0000
Message-ID: <372991.patch.986a77db8681@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/986a77db8681b0c169be11f03efab168bf3a2b03
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 1c7e42e3257b..2a0cc7bfafc3 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -17,7 +17,7 @@ let
 
       echo "DEBUG::: Directory not found. Fuck."
 
-      mkdir -p "$$HOME/.aces64/War-Thunder-086d99e"
+      mkdir -p "$HOME/.aces64/War-Thunder-086d99e"
       cd "$HOME/.aces64/War-Thunder-086d99e"
 
       echo "DEBUG::: Directory created and CD'ed."
@@ -128,7 +128,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
 
   desktopItem = makeDesktopItem {
     name = "War-Thunder";
-    exec = acesx86_64;
+    exec = "${acesx86_64}/bin/acesx86_64";
     icon = "launcher";
     desktopName = "War Thunder";
     genericName = "War Thunder";
