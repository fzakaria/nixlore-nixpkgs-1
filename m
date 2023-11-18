From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] discord-development: 0.0.234 -> 0.0.1
Date: Sat, 18 Nov 2023 20:23:23 +0000
Message-ID: <268359.patch.19af779bdfa3@nixpkgs.nixlore.dev>
In-Reply-To: <268359@nixpkgs.nixlore.dev>
References: <268359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268359/commits/19af779bdfa35a3805519fe79604b7e3dbd41303
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a downgrade but

discord-development-0.0.1.tar.gz: gzip compressed data, last modified: Tue Oct 17 00:03:33 2023

(cherry picked from commit ecb7224d3f61ed82505fa1f8a7ba4a605e3f8e84)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 8842b55ff6df..fec7658539e3 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -4,7 +4,7 @@ let
     stable = "0.0.32";
     ptb = "0.0.51";
     canary = "0.0.171";
-    development = "0.0.234";
+    development = "0.0.1";
   } else {
     stable = "0.0.280";
     ptb = "0.0.80";
@@ -28,7 +28,7 @@ let
       };
       development = fetchurl {
         url = "https://dl-development.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
-        hash = "sha256-R5UwgpXgb32mEohTzyRVXmumcgPl8UPan3UjmLFLxLo=";
+        hash = "sha256-ogLOZZ9pTXB01TqdnmdORIzZ8GbGzskUzbG4E68gZwY=";
       };
     };
     x86_64-darwin = {
