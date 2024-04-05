From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] discord-canary: 0.0.435 -> 0.0.451
Date: Fri, 05 Apr 2024 09:57:59 +0000
Message-ID: <301789.patch.d8c25796115e@nixpkgs.nixlore.dev>
In-Reply-To: <301789@nixpkgs.nixlore.dev>
References: <301789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301789/commits/d8c25796115e7f8e09ebd2065bac59a505116d66
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff1203ea7c1004b22cbd2a3d966f3b8de6dd2857)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index cbf521c2e17f..d794156aa86c 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -8,9 +8,9 @@ let
       development = "0.0.16";
     } else {
       ptb = "0.0.102";
-      canary = "0.0.435";
       development = "0.0.31";
       stable = "0.0.298";
+      canary = "0.0.451";
     };
   version = versions.${branch};
   srcs = rec {
@@ -43,7 +43,7 @@ let
       };
       canary = fetchurl {
         url = "https://dl-canary.discordapp.net/apps/osx/${version}/DiscordCanary.dmg";
-        hash = "sha256-Jreet8EstaTAYAmQrzRaJE/b+xwgRVXIW8elEY7amvw=";
+        hash = "sha256-psVm0eXDHVBGNb/R0kHbvz/4ilyIg4xlOj/CwkwlvgM=";
       };
       development = fetchurl {
         url = "https://dl-development.discordapp.net/apps/osx/${version}/DiscordDevelopment.dmg";
