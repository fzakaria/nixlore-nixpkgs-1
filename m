From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] discord-development: 0.0.1 -> 0.0.0
Date: Sat, 18 Nov 2023 20:26:18 +0000
Message-ID: <268361.patch.a55e4768bdb0@nixpkgs.nixlore.dev>
In-Reply-To: <268361@nixpkgs.nixlore.dev>
References: <268361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268361/commits/a55e4768bdb0de875bfe3c565ffeab5690c04f46
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b68ef179bd5f1819403624d9380c071cc000efdc)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 8fbe4df99470..d78b436b9abc 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -4,7 +4,7 @@ let
     stable = "0.0.35";
     ptb = "0.0.56";
     canary = "0.0.184";
-    development = "0.0.1";
+    development = "0.0.0";
   } else {
     stable = "0.0.282";
     ptb = "0.0.84";
@@ -28,7 +28,7 @@ let
       };
       development = fetchurl {
         url = "https://dl-development.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
-        hash = "sha256-ogLOZZ9pTXB01TqdnmdORIzZ8GbGzskUzbG4E68gZwY=";
+        hash = "sha256-/+9NyreRkXu2++uhwCh3/C1Cos39hfzB0Yjf0Otg9pk=";
       };
     };
     x86_64-darwin = {
