From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] discord: sort `meta.maintainers` alphabetically
Date: Tue, 08 Oct 2024 17:05:42 +0000
Message-ID: <347313.patch.403b09768a73@nixpkgs.nixlore.dev>
In-Reply-To: <347313@nixpkgs.nixlore.dev>
References: <347313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347313/commits/403b09768a7376fff6a4861d94bb0a83591524d5
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index e82f2c9fe0b6..51c4cc1a39f9 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -72,10 +72,10 @@ let
     license = licenses.unfree;
     mainProgram = "discord";
     maintainers = with maintainers; [
-      Scrumplex
       artturin
       infinidoge
       jopejoe1
+      Scrumplex
     ];
     platforms = [
       "x86_64-linux"
