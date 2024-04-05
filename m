From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] discord: 0.0.296 -> 0.0.298
Date: Fri, 05 Apr 2024 09:37:22 +0000
Message-ID: <301783.patch.bf240654aa27@nixpkgs.nixlore.dev>
In-Reply-To: <301783@nixpkgs.nixlore.dev>
References: <301783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301783/commits/bf240654aa275e84e99c3920a1b70de5de3930f2
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60d5c00005150473b5c5d1dd6276eec311c264d1)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 56d07ce2daea..5a25a728a628 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -7,10 +7,10 @@ let
       canary = "0.0.323";
       development = "0.0.16";
     } else {
-      stable = "0.0.296";
       ptb = "0.0.102";
       canary = "0.0.435";
       development = "0.0.31";
+      stable = "0.0.298";
     };
   version = versions.${branch};
   srcs = rec {
@@ -35,7 +35,7 @@ let
     x86_64-darwin = {
       stable = fetchurl {
         url = "https://dl.discordapp.net/apps/osx/${version}/Discord.dmg";
-        hash = "sha256-0bSyL/J2P1pVzv9pFTNSR3V2NkQcDTd74t8KT+WVd64=";
+        hash = "sha256-GlTebQ16sRgHdpB9+Jw7dn+KVZ6qIrAmWBSypTcoFmE=";
       };
       ptb = fetchurl {
         url = "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
