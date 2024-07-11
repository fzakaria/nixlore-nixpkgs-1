From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pkgsCross.aarch64-darwin.discord: 0.0.309 -> 0.0.310
Date: Thu, 11 Jul 2024 19:32:42 +0000
Message-ID: <326370.patch.0e21682ff174@nixpkgs.nixlore.dev>
In-Reply-To: <326370@nixpkgs.nixlore.dev>
References: <326370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326370/commits/0e21682ff1741736b76ee3c040aecf5dc74cdb2a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acdbfb6175704bf7ad1ca89b38b5f319c8c842ab)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 80e0c4e7a9b5..c26e2e817772 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -7,7 +7,7 @@ let
       canary = "0.0.450";
       development = "0.0.22";
     } else {
-      stable = "0.0.309";
+      stable = "0.0.310";
       ptb = "0.0.121";
       canary = "0.0.547";
       development = "0.0.43";
@@ -35,7 +35,7 @@ let
     x86_64-darwin = {
       stable = fetchurl {
         url = "https://dl.discordapp.net/apps/osx/${version}/Discord.dmg";
-        hash = "sha256-9Tfn+dxvhgNjSdfj8Irb/5VU3kn39DX6hdKkppJ6HeU=";
+        hash = "sha256-zQ4/S2BpQDuU3ReKaNh31DRHS4S6FFUo6Y6YjGB1/mE=";
       };
       ptb = fetchurl {
         url = "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
