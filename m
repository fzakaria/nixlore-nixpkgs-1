From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: add `startupWMClass`
Date: Tue, 11 Feb 2025 13:12:17 +0000
Message-ID: <381157.patch.4abe0b889cd3@nixpkgs.nixlore.dev>
In-Reply-To: <381157@nixpkgs.nixlore.dev>
References: <381157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381157/commits/4abe0b889cd387d0fb6a5cdc1e8a709e348f7216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c30d129071627882d058bd6cb1e91137f6c2dcb5)
---
 .../applications/networking/instant-messengers/discord/linux.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index a7c41de91166..e35a4dbbdc77 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -208,6 +208,7 @@ stdenv.mkDerivation rec {
       "InstantMessaging"
     ];
     mimeTypes = [ "x-scheme-handler/discord" ];
+    startupWMClass = "discord";
   };
 
   passthru = {
