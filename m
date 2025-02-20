From: "Fournux" <fournux@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_discord-ptb:_0.0.130_=E2=86=92_0.0.131?=
Date: Thu, 20 Feb 2025 17:55:51 +0000
Message-ID: <383712.patch.7ca9eab1c2b0@nixpkgs.nixlore.dev>
In-Reply-To: <383712@nixpkgs.nixlore.dev>
References: <383712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383712/commits/7ca9eab1c2b0c1787e1ba454c5c6500b71ca3849
X-GitHub-Login: Fournux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 40e5a50b8c79..e8b831f02fbe 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -10,7 +10,7 @@ let
     if stdenv.hostPlatform.isLinux then
       {
         stable = "0.0.85";
-        ptb = "0.0.130";
+        ptb = "0.0.131";
         canary = "0.0.585";
         development = "0.0.68";
       }
@@ -30,7 +30,7 @@ let
       };
       ptb = fetchurl {
         url = "https://ptb.dl2.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
-        hash = "sha256-MuFPQK9HgTgkZV/48OazJfBXFgrEjT57SNKnq9HKD4s=";
+        hash = "sha256-KmjYQ7IDcNacXL9r2XUr3QcucQRH7/NL5t49vU4BFPA=";
       };
       canary = fetchurl {
         url = "https://canary.dl2.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
