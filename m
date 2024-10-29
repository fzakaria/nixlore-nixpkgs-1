From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] telegram-bot-api: 7.3 -> 7.10
Date: Tue, 29 Oct 2024 12:38:25 +0000
Message-ID: <352099.patch.c19173b97d7a@nixpkgs.nixlore.dev>
In-Reply-To: <352099@nixpkgs.nixlore.dev>
References: <352099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352099/commits/c19173b97d7a0ee22bf59f39c3453a599dc48e8f
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/telegram-bot-api/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/telegram-bot-api/default.nix b/pkgs/servers/telegram-bot-api/default.nix
index 3481b853715d..dce7eea0ccd6 100644
--- a/pkgs/servers/telegram-bot-api/default.nix
+++ b/pkgs/servers/telegram-bot-api/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "telegram-bot-api";
-  version = "7.3";
+  version = "7.10";
 
   src = fetchFromGitHub {
     repo = "telegram-bot-api";
     owner = "tdlib";
-    rev = "5951bfbab8b1274437c613c1c48d91be2a050371";
-    hash = "sha256-5aNZqP4K+zP7q1+yllr6fysEcewhh/V9Vl6GXQolanI=";
+    rev = "a186a9ae823d91678ace87ef5b920688c555f5b5";
+    hash = "sha256-1oGDR9WLWC/0QyAmTkMWkbkD+49/gU/nWBZq0mMOl8g=";
     fetchSubmodules = true;
   };
 
