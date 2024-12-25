From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lutris: remove xboxdrv
Date: Wed, 25 Dec 2024 19:56:18 +0000
Message-ID: <368175.patch.11f401f7ccb7@nixpkgs.nixlore.dev>
In-Reply-To: <368175@nixpkgs.nixlore.dev>
References: <368175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368175/commits/11f401f7ccb730ff5734a6490d5b2d4990177d6a
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 27b05e427b13..ecd4d2c1c6a0 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -42,7 +42,6 @@
   psmisc,
   mesa-demos,
   vulkan-tools,
-  xboxdrv,
   pulseaudio,
   p7zip,
   xgamma,
@@ -61,7 +60,6 @@ let
     psmisc
     mesa-demos
     vulkan-tools
-    xboxdrv
     pulseaudio
     p7zip
     xgamma
