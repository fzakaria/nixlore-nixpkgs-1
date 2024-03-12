From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pkgsCross.aarch64-darwin.discord: 0.0.294 -> 0.0.296
Date: Tue, 12 Mar 2024 20:18:22 +0000
Message-ID: <295406.patch.bfb3d8fd5c9c@nixpkgs.nixlore.dev>
In-Reply-To: <295406@nixpkgs.nixlore.dev>
References: <295406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295406/commits/bfb3d8fd5c9c01648466cab9c850e9ce7f2ac3e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b916be2028396f0821e9772486a8fd00683815c0)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 9886d07098c4..18de222e3ce6 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -7,7 +7,7 @@ let
       canary = "0.0.300";
       development = "0.0.14";
     } else {
-      stable = "0.0.294";
+      stable = "0.0.296";
       ptb = "0.0.97";
       canary = "0.0.416";
       development = "0.0.30";
@@ -35,7 +35,7 @@ let
     x86_64-darwin = {
       stable = fetchurl {
         url = "https://dl.discordapp.net/apps/osx/${version}/Discord.dmg";
-        hash = "sha256-OzaAHCGusctuQk2uzJhCQCTI6SNRGQZXbQ0FgPZLV8w=";
+        hash = "sha256-0bSyL/J2P1pVzv9pFTNSR3V2NkQcDTd74t8KT+WVd64=";
       };
       ptb = fetchurl {
         url = "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
