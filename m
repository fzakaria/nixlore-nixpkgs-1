From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] deepin: don't use aliases
Date: Fri, 15 Mar 2024 08:30:35 +0000
Message-ID: <296102.patch.19a2141549f7@nixpkgs.nixlore.dev>
In-Reply-To: <296102@nixpkgs.nixlore.dev>
References: <296102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296102/commits/19a2141549f75cd6f4e20be7350e5408a8f3071f
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/deepin.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/deepin.nix b/nixos/modules/services/x11/desktop-managers/deepin.nix
index e6f221201013..88eedfda948a 100644
--- a/nixos/modules/services/x11/desktop-managers/deepin.nix
+++ b/nixos/modules/services/x11/desktop-managers/deepin.nix
@@ -134,11 +134,11 @@ in
             libsForQt5.kde-gtk-config # deepin-api/gtk-thumbnailer need
             libsForQt5.kglobalaccel
             xsettingsd # lightdm-deepin-greeter
-            dtkcommon
-            dtkcore
-            dtkgui
-            dtkwidget
-            dtkdeclarative
+            libsForQt5.dtkcommon
+            libsForQt5.dtkcore
+            libsForQt5.dtkgui
+            libsForQt5.dtkwidget
+            libsForQt5.dtkdeclarative
             qt5platform-plugins
             deepin-pw-check
             deepin-turbo
