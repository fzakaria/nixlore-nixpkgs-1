From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pkgsCross.aarch64-darwin.discord: 0.0.318 -> 0.0.320
Date: Tue, 24 Sep 2024 12:43:36 +0000
Message-ID: <344204.patch.7a978a6ba77f@nixpkgs.nixlore.dev>
In-Reply-To: <344204@nixpkgs.nixlore.dev>
References: <344204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344204/commits/7a978a6ba77f3aa4b39bc85c3f7cdb129ee236fe
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 4ce6d36c3709..25337ce709f6 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -7,7 +7,7 @@ let
       canary = "0.0.492";
       development = "0.0.27";
     } else {
-      stable = "0.0.318";
+      stable = "0.0.320";
       ptb = "0.0.133";
       canary = "0.0.591";
       development = "0.0.49";
@@ -35,7 +35,7 @@ let
     x86_64-darwin = {
       stable = fetchurl {
         url = "https://dl.discordapp.net/apps/osx/${version}/Discord.dmg";
-        hash = "sha256-Ot6IM6EAg4MQPp0JqvUOZNAor6Nr6luc6pGY+722GMo=";
+        hash = "sha256-isD+HkbZhoGa1HwYKp7ZIH2n3kxzj6Au3UqRgXZApDg=";
       };
       ptb = fetchurl {
         url = "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
