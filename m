From: "TheDuckWithAMonocle" <theduckwithamonocle@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "session-desktop: 1.11.4 -> 1.11.5"
Date: Fri, 05 Jan 2024 09:23:24 +0000
Message-ID: <278901.patch.3b490c9b6e65@nixpkgs.nixlore.dev>
In-Reply-To: <278901@nixpkgs.nixlore.dev>
References: <278901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278901/commits/3b490c9b6e65756a1c6d8a37e97f7fe4de39c618
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8480af1d36a9d397bb59ee5348f4fbc4a280f38f.
---
 .../networking/instant-messengers/session-desktop/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
index 71e456488399..6ae9f7250c65 100644
--- a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -13,7 +13,7 @@ let
 
   src = fetchurl {
     url = "https://github.com/oxen-io/session-desktop/releases/download/v${version}/session-desktop-linux-x86_64-${version}.AppImage";
-    hash = "sha256-4a66bc7b7035b5fec99a7952e266ed945f7c3b0e5a44fab0f9a5288adcc28e69=";
+    hash = "sha256-fSa113BYpTZ4jvxroQsoslAkWfQr4/ROkgVOFyiVsKQ=";
   };
   appimage = appimageTools.wrapType2 {
     inherit version pname src;
