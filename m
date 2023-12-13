From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] discord-development: 0.0.0 -> 0.0.1
Date: Wed, 13 Dec 2023 19:07:37 +0000
Message-ID: <274040.patch.3464580fd139@nixpkgs.nixlore.dev>
In-Reply-To: <274040@nixpkgs.nixlore.dev>
References: <274040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274040/commits/3464580fd139a843b7fe9973cff98c61548fa318
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee0d586f8c8b4e67a4135ffd49e8e29c13286f6d)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index d2cb1c042219..1e192d8d5ace 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -5,7 +5,7 @@ let
       stable = "0.0.37";
       ptb = "0.0.59";
       canary = "0.0.213";
-      development = "0.0.0";
+      development = "0.0.1";
     } else {
       stable = "0.0.284";
       ptb = "0.0.87";
@@ -29,7 +29,7 @@ let
       };
       development = fetchurl {
         url = "https://dl-development.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
-        hash = "sha256-/+9NyreRkXu2++uhwCh3/C1Cos39hfzB0Yjf0Otg9pk=";
+        hash = "sha256-unzPakomF2hmiikrNfnOueBdcuZCz2z3oCA7Djn6OmY=";
       };
     };
     x86_64-darwin = {
