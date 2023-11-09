From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip icon
Date: Thu, 09 Nov 2023 14:58:05 +0000
Message-ID: <266474.patch.92cefc43c7d7@nixpkgs.nixlore.dev>
In-Reply-To: <266474@nixpkgs.nixlore.dev>
References: <266474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266474/commits/92cefc43c7d706b4fcf614ad50f63c4f620032fa
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs a bump of nixos-artwork to actually include the icon
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index f7b94c39d1dd..926bb524d001 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -429,7 +429,7 @@ let
       echo "If you see this message, your EFI system doesn't support this feature."
       echo ""
     }
-    menuentry 'Next EFI boot entry' {
+    menuentry 'Next EFI boot entry' --class next-boot-entry {
       exit
     }
     menuentry 'Shutdown' --class shutdown {
