From: "Naxdy" <naxdy@polskalemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: install xsettingsd
Date: Mon, 04 Mar 2024 13:49:38 +0000
Message-ID: <293253.patch.5dc3abacbe85@nixpkgs.nixlore.dev>
In-Reply-To: <293253@nixpkgs.nixlore.dev>
References: <293253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293253/commits/5dc3abacbe85c1378b02b40786efc44d2ede3a6a
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
index bc246b1af278..c03b1785f7c9 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma6.nix
@@ -101,6 +101,7 @@ in {
         libplasma # provides Kirigami platform theme
         plasma-integration # provides Qt platform theme
         kde-gtk-config
+        pkgs.xsettingsd
 
         # Artwork + themes
         breeze
