From: "polygon" <147038349+dasPolygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplex-chat-desktop: 5.4.4 -> 5.5.1
Date: Mon, 05 Feb 2024 18:13:34 +0000
Message-ID: <286541.patch.001b2bc90383@nixpkgs.nixlore.dev>
In-Reply-To: <286541@nixpkgs.nixlore.dev>
References: <286541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286541/commits/001b2bc903838e1462d55ac3a12016ea0b4cde83
X-GitHub-Login: dasPolygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 2fb556080961..382b6d911885 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "simplex-chat-desktop";
-  version = "5.4.4";
+  version = "5.5.1";
 
   src = fetchurl {
     url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
-    hash = "sha256-f4P31e099bKBKsavP5f+xBGsqQfM6CYgUtUIOLe+cAE=";
+    hash = "sha256-O8QKan5kFF+9CUYXxnj6tp0Bl1RqWS2jA6cI/1L55cc=";
   };
 
   appimageContents = appimageTools.extract {
