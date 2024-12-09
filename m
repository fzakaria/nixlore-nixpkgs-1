From: "Pogobanane" <aenderboy@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions: update collision renames
Date: Mon, 09 Dec 2024 21:33:04 +0000
Message-ID: <363731.patch.ec55b0a92be3@nixpkgs.nixlore.dev>
In-Reply-To: <363731@nixpkgs.nixlore.dev>
References: <363731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363731/commits/ec55b0a92be3e63336f5a437d691fd090d8c9672
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 47e07506851db10165af5c2df9e18288b69f9e8f)
---
 pkgs/desktops/gnome/extensions/extensionRenames.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
index 95dbcf60fa04..5c1e5bfbf4be 100644
--- a/pkgs/desktops/gnome/extensions/extensionRenames.nix
+++ b/pkgs/desktops/gnome/extensions/extensionRenames.nix
@@ -20,9 +20,15 @@
   "batterytime@typeof.pw" = "battery-time-2";
   "batime@martin.zurowietz.de" = "battery-time";
 
+  "nepali-date@biplab" = "nepali-calendar";
+  "nepali-calendar-gs-extension@subashghimire.info.np" = "nepali-calendar-2";
+
   "power-profile-indicator@laux.wtf" = "power-profile-indicator";
   "power-profile@fthx" = "power-profile-indicator-2";
 
+  "fullscreen-to-empty-workspace@aiono.dev" = "fullscreen-to-empty-workspace";
+  "fullscreen-to-empty-workspace2@corgijan.dev" = "fullscreen-to-empty-workspace-2";
+
   # ############################################################################
   # These extensions no longer collide. We preserve the old attribute name for backwards compatibility.
   "floatingDock@sun.wxg@gmail.com" = "floating-dock-2";
