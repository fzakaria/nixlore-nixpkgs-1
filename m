From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] discord: sort `meta` alphabetically
Date: Sun, 13 Oct 2024 16:27:29 +0000
Message-ID: <348303.patch.75836f860d99@nixpkgs.nixlore.dev>
In-Reply-To: <348303@nixpkgs.nixlore.dev>
References: <348303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348303/commits/75836f860d9992bebfc23bf98afbba6642c11b49
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 209450e50fc1e345d197ab5934fe2cc716b45ed0)
---
 .../networking/instant-messengers/discord/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 2589168cfd3b..a7746dadf836 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -67,10 +67,10 @@ let
 
   meta = with lib; {
     description = "All-in-one cross-platform voice and text chat for gamers";
-    homepage = "https://discordapp.com/";
     downloadPage = "https://discordapp.com/download";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    homepage = "https://discordapp.com/";
     license = licenses.unfree;
+    mainProgram = "discord";
     maintainers = with maintainers; [
       Scrumplex
       artturin
@@ -82,7 +82,7 @@ let
       "x86_64-darwin"
       "aarch64-darwin"
     ];
-    mainProgram = "discord";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
   package = if stdenv.hostPlatform.isLinux then ./linux.nix else ./darwin.nix;
 
