From: "phucleeuwu" <125681538+phucleeuwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.bypass "25.3.2-unstable-2025-04-22" to 25.3.2-unstable-2025-05-11
Date: Sun, 11 May 2025 14:58:54 +0000
Message-ID: <406195.patch.6b43035f5267@nixpkgs.nixlore.dev>
In-Reply-To: <406195@nixpkgs.nixlore.dev>
References: <406195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406195/commits/6b43035f52675cae28b6e39e909cc18c29b44277
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/bypass/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/bypass/default.nix b/pkgs/by-name/ya/yazi/plugins/bypass/default.nix
index 9574e9ff9bd9..98e4b0c3f158 100644
--- a/pkgs/by-name/ya/yazi/plugins/bypass/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/bypass/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "bypass.yazi";
-  version = "25.3.2-unstable-2025-04-22";
+  version = "25.3.2-unstable-2025-05-11";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "bypass.yazi";
-    rev = "17e86529b2aa8ea7c08e117debf7c55044f9edb4";
-    hash = "sha256-Q5g23sCGx9Ecm350ZiGKA1OaRieECWtF1xe22WzTtdY=";
+    rev = "85b5e9624a9eaa14c70b17b873209a2054f4062a";
+    hash = "sha256-2fblXb2uE6tq9goZKzMFgiEUVsx+uaRLyIq9BzTM8KA=";
   };
 
   meta = {
