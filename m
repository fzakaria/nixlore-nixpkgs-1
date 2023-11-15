From: "sefidel" <contact@sefidel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schildichat-desktop: electron_25 -> electron_26
Date: Wed, 15 Nov 2023 07:55:51 +0000
Message-ID: <267618.patch.dfbae08136a7@nixpkgs.nixlore.dev>
In-Reply-To: <267618@nixpkgs.nixlore.dev>
References: <267618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267618/commits/dfbae08136a771c6de85bbc3d61f56ad726604ab
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa3db4d3dba3..1b1a601bc64a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7805,7 +7805,7 @@ with pkgs;
 
   schildichat-desktop = callPackage ../applications/networking/instant-messengers/schildichat/schildichat-desktop.nix {
     inherit (darwin.apple_sdk.frameworks) Security AppKit CoreServices;
-    electron = electron_25;
+    electron = electron_26;
   };
   schildichat-desktop-wayland = writeScriptBin "schildichat-desktop" ''
     #!/bin/sh
