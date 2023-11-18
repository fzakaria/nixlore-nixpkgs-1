From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] discord: 0.0.281 -> 0.0.282
Date: Sat, 18 Nov 2023 20:25:12 +0000
Message-ID: <268360.patch.0debc191a0b0@nixpkgs.nixlore.dev>
In-Reply-To: <268360@nixpkgs.nixlore.dev>
References: <268360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268360/commits/0debc191a0b0b492f77e9203b65fcdc4c2f25e95
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5aa06e27cf309a5bb3139f278f384f5f7bb8a320)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 1ab082b5b226..c85b92107c67 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -6,7 +6,7 @@ let
     canary = "0.0.173";
     development = "0.0.1";
   } else {
-    stable = "0.0.281";
+    stable = "0.0.282";
     ptb = "0.0.82";
     canary = "0.0.320";
     development = "0.0.2";
@@ -34,7 +34,7 @@ let
     x86_64-darwin = {
       stable = fetchurl {
         url = "https://dl.discordapp.net/apps/osx/${version}/Discord.dmg";
-        hash = "sha256-Qxh9K0u99xfsVPJyAD3bFeZPxBXg2EeDyM+rbF80EC8=";
+        hash = "sha256-3WeC+4W9+tpXNXqETorQfnE1HZWCqRkBqW0JM7whRCw=";
       };
       ptb = fetchurl {
         url = "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
