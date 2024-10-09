From: "Zhiyong (Justin) He" <justin.he814@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update nixos/modules/services/desktops/flatpak.md
Date: Wed, 09 Oct 2024 21:58:10 +0000
Message-ID: <347605.patch.fd3960b8813b@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605/commits/fd3960b8813b8674382e31caa5d9deb62d7a528e
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Masum Reza <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/services/desktops/flatpak.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
index 8590d5723142..0ef0da9f14af 100644
--- a/nixos/modules/services/desktops/flatpak.md
+++ b/nixos/modules/services/desktops/flatpak.md
@@ -25,7 +25,7 @@ in other cases, you will need to add something like the following to your
 }
 ```
 
-## NixOS-integrated Flatpak Package Management {#nixos-integrated-flatpak-package-management}
+## Declarative Flatpak management {#module-services-flatpak-declarative-manage}
 NixOS now supports integrated management of Flatpak packages. You can specify
 Flatpak packages to be installed or removed through your {file}`configuration.nix`:
 ```nix
