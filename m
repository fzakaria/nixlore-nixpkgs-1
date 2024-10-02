From: "21paradox" <1036339815@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/installer/cd-dvd: background_image typo fix
Date: Wed, 02 Oct 2024 17:44:19 +0000
Message-ID: <345984.patch.7b5fbcb94eed@nixpkgs.nixlore.dev>
In-Reply-To: <345984@nixpkgs.nixlore.dev>
References: <345984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345984/commits/7b5fbcb94eed258244ec36ad5f66bab8dfbd2276
X-GitHub-Login: 21paradox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 45c3a02e2de8..c54ee5b56b20 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -203,7 +203,7 @@ let
       # Load theme fonts
       $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/EFI/BOOT/grub-theme/%P\n")
     '' else ''
-    if background_image (\$root)/EFI/BOOT/efi-background.png; then
+      if background_image (\$root)/EFI/BOOT/efi-background.png; then
         # Black background means transparent background when there
         # is a background image set... This seems undocumented :(
         set color_normal=black/black
