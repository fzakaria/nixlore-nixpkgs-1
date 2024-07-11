From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] discord-development: 0.0.21 -> 0.0.22
Date: Thu, 11 Jul 2024 19:32:41 +0000
Message-ID: <326370.patch.9679441d0f7f@nixpkgs.nixlore.dev>
In-Reply-To: <326370@nixpkgs.nixlore.dev>
References: <326370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326370/commits/9679441d0f7f134f4353442442ca44aff01b9667
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae47299f5ac4062ac50ffbda49a850eebb6f65be)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 9c6b9a3d09d9..80e0c4e7a9b5 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -5,7 +5,7 @@ let
       stable = "0.0.59";
       ptb = "0.0.93";
       canary = "0.0.450";
-      development = "0.0.21";
+      development = "0.0.22";
     } else {
       stable = "0.0.309";
       ptb = "0.0.121";
@@ -29,7 +29,7 @@ let
       };
       development = fetchurl {
         url = "https://dl-development.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
-        hash = "sha256-LgRrQ2z0/mx9Xvkb7hOrhmOqaETiBITgJDO9vce/wtk=";
+        hash = "sha256-dSoi/YZra8SRbV1rvbtKkyHmhfTb+A6mja8zZ9Y5JNo=";
       };
     };
     x86_64-darwin = {
