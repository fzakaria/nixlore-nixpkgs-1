From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] discord-ptb: 0.0.102 -> 0.0.105
Date: Fri, 05 Apr 2024 09:37:25 +0000
Message-ID: <301783.patch.00cf923236cd@nixpkgs.nixlore.dev>
In-Reply-To: <301783@nixpkgs.nixlore.dev>
References: <301783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301783/commits/00cf923236cd6e5386ae64f6b6d2945236930c86
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f6f827c98a6808ed9d55b76ef35902189ceaaa1)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index d794156aa86c..c72acd3882b2 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -7,9 +7,9 @@ let
       canary = "0.0.326";
       development = "0.0.16";
     } else {
-      ptb = "0.0.102";
       development = "0.0.31";
       stable = "0.0.298";
+      ptb = "0.0.105";
       canary = "0.0.451";
     };
   version = versions.${branch};
@@ -39,7 +39,7 @@ let
       };
       ptb = fetchurl {
         url = "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
-        hash = "sha256-33x6M++EsRJXTbsC4BCa21Yz7cbAhsosPO1WqYq/lCY=";
+        hash = "sha256-X5bYO1D5eWTYh22v4R274OhjTsVv70XCyrMqeRlt0Bo=";
       };
       canary = fetchurl {
         url = "https://dl-canary.discordapp.net/apps/osx/${version}/DiscordCanary.dmg";
