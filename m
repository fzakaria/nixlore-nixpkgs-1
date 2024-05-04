From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] webcord-vencord: disable nixpkgs-update
Date: Sat, 04 May 2024 06:21:02 +0000
Message-ID: <308993.patch.01575f3de7c2@nixpkgs.nixlore.dev>
In-Reply-To: <308993@nixpkgs.nixlore.dev>
References: <308993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308993/commits/01575f3de7c2cee5cea605d26eeab6d4ea2ea27c
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update bot gets easily confused between webcord and webcord-vencord, so disable nixpkgs-update for the latter
---
 .../instant-messengers/webcord/webcord-vencord/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
index 47e067345547..3f0c743cf280 100644
--- a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
@@ -4,6 +4,7 @@
 , vencord-web-extension
 }:
 
+# nixpkgs-update: no auto update
 webcord.overrideAttrs (old: {
   pname = "webcord-vencord";
 
