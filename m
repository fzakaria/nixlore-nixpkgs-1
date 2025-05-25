From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/redmine: Remove some spurious empty lines
Date: Sun, 25 May 2025 00:09:13 +0000
Message-ID: <410671.patch.38d4b809a189@nixpkgs.nixlore.dev>
In-Reply-To: <410671@nixpkgs.nixlore.dev>
References: <410671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410671/commits/38d4b809a18900b138468aeef62b44535d672ba8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index e4d6d759abaa..1fe448d3b3ca 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -272,7 +272,6 @@ in
 
   # implementation
   config = lib.mkIf cfg.enable {
-
     assertions = [
       {
         assertion =
@@ -486,7 +485,6 @@ in
         SystemCallArchitectures = "native";
         UMask = 27;
       };
-
     };
 
     users.users = lib.optionalAttrs (cfg.user == "redmine") {
@@ -500,7 +498,6 @@ in
     users.groups = lib.optionalAttrs (cfg.group == "redmine") {
       redmine.gid = config.ids.gids.redmine;
     };
-
   };
 
   meta.maintainers = with lib.maintainers; [ felixsinger ];
