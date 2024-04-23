From: "Dmitry Chermnykh" <76gh6rvso@relay.firefox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: add qtimageformats to the requiredPackages
Date: Tue, 23 Apr 2024 09:19:16 +0000
Message-ID: <306227.patch.8abd7b32202d@nixpkgs.nixlore.dev>
In-Reply-To: <306227@nixpkgs.nixlore.dev>
References: <306227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306227/commits/8abd7b32202df6c492446edb05ef925af1515e18
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for qt6 apps to be able to work with certain image formats such as .webp and .avif

Closes https://github.com/NixOS/nixpkgs/issues/304523
---
 nixos/modules/services/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 856d36b8a303..d102ef167e31 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -74,6 +74,7 @@ in {
         kguiaddons # provides geo URL handlers
         kiconthemes # provides Qt plugins
         kimageformats # provides Qt plugins
+        qtimageformats # provides optional image formats such as .webp and .avif
         kio # provides helper service + a bunch of other stuff
         kpackage # provides kpackagetool tool
         kservice # provides kbuildsycoca6 tool
