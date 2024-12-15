From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weechat: 4.4.4 -> 4.5.0
Date: Sun, 15 Dec 2024 11:24:55 +0000
Message-ID: <365341.patch.388a09e8c171@nixpkgs.nixlore.dev>
In-Reply-To: <365341@nixpkgs.nixlore.dev>
References: <365341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365341/commits/388a09e8c171eaec732a5c264d6ea9a4eb267d9c
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/weechat/weechat/releases/tag/v4.5.0
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index d647126750dc..cca611a95129 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -100,14 +100,14 @@ let
 in
 assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 stdenv.mkDerivation rec {
-  version = "4.4.4";
+  version = "4.5.0";
   pname = "weechat";
 
   hardeningEnable = [ "pie" ];
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-qPS7dow9asPqHrTm3Hp7su4ZtzSnLMWOBjR22ujz0Hc=";
+    hash = "sha256-uF6ACvD3yfLWDXLA9+Vqu6pgJ0pNR74XQHkHKS2jA5g=";
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
