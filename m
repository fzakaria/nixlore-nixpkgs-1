From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pkgsCross.x86_64-darwin.discord: 0.0.330 -> 0.0.331
Date: Tue, 07 Jan 2025 12:59:45 +0000
Message-ID: <371793.patch.67ebbb6715d5@nixpkgs.nixlore.dev>
In-Reply-To: <371793@nixpkgs.nixlore.dev>
References: <371793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371793/commits/67ebbb6715d5357a487f40285b165281b08c2f10
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 2d0e4413d46a..87948f9ebd6c 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -16,7 +16,7 @@ let
       }
     else
       {
-        stable = "0.0.330";
+        stable = "0.0.331";
         ptb = "0.0.153";
         canary = "0.0.661";
         development = "0.0.68";
@@ -44,7 +44,7 @@ let
     x86_64-darwin = {
       stable = fetchurl {
         url = "https://stable.dl2.discordapp.net/apps/osx/${version}/Discord.dmg";
-        hash = "sha256-wLDr2jtjPsV3rUsFCNKKHXTwGPdoR/whLmr4w8I7x+U=";
+        hash = "sha256-U37JyZwPmsk6ArD8Lz0xAiy/I78H+wHSig3+1BpD9iA=";
       };
       ptb = fetchurl {
         url = "https://ptb.dl2.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
