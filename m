From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/49] deepin: don't install deepin-turbo as it's unmaintained
Date: Sat, 11 May 2024 08:30:35 +0000
Message-ID: <310778.patch.ccbf715d43d8@nixpkgs.nixlore.dev>
In-Reply-To: <310778@nixpkgs.nixlore.dev>
References: <310778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310778/commits/ccbf715d43d813d1686e225a5db20d4a43b25c34
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/deepin.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/deepin.nix b/nixos/modules/services/x11/desktop-managers/deepin.nix
index 30bd14adb419..bd3484abfb9d 100644
--- a/nixos/modules/services/x11/desktop-managers/deepin.nix
+++ b/nixos/modules/services/x11/desktop-managers/deepin.nix
@@ -141,7 +141,6 @@ in
             dtkdeclarative
             qt5platform-plugins
             deepin-pw-check
-            deepin-turbo
 
             dde-account-faces
             deepin-icon-theme
