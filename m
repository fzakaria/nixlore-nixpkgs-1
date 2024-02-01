From: "thegreenpaper" <72031849+thegreenpaper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update bin.nix
Date: Thu, 01 Feb 2024 22:00:47 +0000
Message-ID: <285646.patch.ec882ef74038@nixpkgs.nixlore.dev>
In-Reply-To: <285646@nixpkgs.nixlore.dev>
References: <285646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285646/commits/ec882ef7403800dbc6aaa5abeb1d4fafbedaa647
X-GitHub-Login: thegreenpaper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest version of Osu!Laser
---
 pkgs/games/osu-lazer/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
index c47792dd7cdf..0348b212024e 100644
--- a/pkgs/games/osu-lazer/bin.nix
+++ b/pkgs/games/osu-lazer/bin.nix
@@ -7,7 +7,7 @@
 
 let
   pname = "osu-lazer-bin";
-  version = "2024.114.0";
+  version = "2024.131.0";
 
   src = {
     aarch64-darwin = fetchzip {
