From: "Zhiyong (Justin) He" <justin.he814@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update nixos/modules/services/desktops/flatpak.md
Date: Wed, 09 Oct 2024 21:58:09 +0000
Message-ID: <347605.patch.406bbf122820@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605/commits/406bbf122820b21ab7885243763e8b1014d350c3
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Masum Reza <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/services/desktops/flatpak.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
index 2a1f08a51b35..8590d5723142 100644
--- a/nixos/modules/services/desktops/flatpak.md
+++ b/nixos/modules/services/desktops/flatpak.md
@@ -71,7 +71,7 @@ Be aware that while Flatpak packages are managed through NixOS, they operate in
 
 Remember that the NixOS Flatpak integration might also have its own quirks, so consider if the problem could be related to how NixOS is managing Flatpak when troubleshooting.
 
-## Manual Package Management {#manual-package-management}
+## Manual Flatpak management {#module-services-flatpak-manual-manage}
 If you prefer to manage Flatpak packages manually, you can still do so.
 
 First, you will need to add a repository, for example,
