From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/lomiri: Add gallery app
Date: Thu, 22 Aug 2024 17:02:38 +0000
Message-ID: <336579.patch.669d0c9dea21@nixpkgs.nixlore.dev>
In-Reply-To: <336579@nixpkgs.nixlore.dev>
References: <336579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336579/commits/669d0c9dea216f3a37d289ff4174abdead850b7c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c1cb41408c4c6381646aea834c0b8350bdc370e)
---
 nixos/modules/services/desktop-managers/lomiri.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 2e293dff4f74..8c74efd9d72a 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -26,6 +26,7 @@ in {
         lomiri-clock-app
         lomiri-download-manager
         lomiri-filemanager-app
+        lomiri-gallery-app
         lomiri-polkit-agent
         lomiri-schemas # exposes some required dbus interfaces
         lomiri-session # wrappers to properly launch the session
