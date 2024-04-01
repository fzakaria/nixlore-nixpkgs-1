From: "Crony Akatsuki" <crony@cronyakatsuki.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feishin: 0.5.1 -> 0.6.1
Date: Mon, 01 Apr 2024 11:43:11 +0000
Message-ID: <300666.patch.467019a193a9@nixpkgs.nixlore.dev>
In-Reply-To: <300666@nixpkgs.nixlore.dev>
References: <300666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300666/commits/467019a193a9d35410df33326c5c1009f2f1a8a6
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump feishin to 0.6.1
Bump electron to 0.26
---
 pkgs/applications/audio/feishin/darwin.nix  | 2 +-
 pkgs/applications/audio/feishin/default.nix | 2 +-
 pkgs/applications/audio/feishin/linux.nix   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/feishin/darwin.nix b/pkgs/applications/audio/feishin/darwin.nix
index 5da2fa6ee025..35b1b62fa704 100644
--- a/pkgs/applications/audio/feishin/darwin.nix
+++ b/pkgs/applications/audio/feishin/darwin.nix
@@ -4,7 +4,7 @@
 , fetchurl
 , unzip
 , mpv
-, electron_24
+, electron_26
 , makeDesktopItem
 , makeWrapper
 , pname
diff --git a/pkgs/applications/audio/feishin/default.nix b/pkgs/applications/audio/feishin/default.nix
index c89d5163c2a6..4105641c65ac 100644
--- a/pkgs/applications/audio/feishin/default.nix
+++ b/pkgs/applications/audio/feishin/default.nix
@@ -8,7 +8,7 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 
   pname = "feishin";
-  version = "0.5.1";
+  version = "0.6.1";
   appname = "Feishin";
 
   meta = with lib; {
diff --git a/pkgs/applications/audio/feishin/linux.nix b/pkgs/applications/audio/feishin/linux.nix
index d503492adfc9..9a3864f60815 100644
--- a/pkgs/applications/audio/feishin/linux.nix
+++ b/pkgs/applications/audio/feishin/linux.nix
@@ -4,7 +4,7 @@
 , fetchurl
 , mpv
 , graphicsmagick
-, electron_24
+, electron_26
 , makeDesktopItem
 , makeWrapper
 , pname
