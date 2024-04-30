From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] budgie.budgie-gsettings-overrides: Drop tap-to-click override
Date: Tue, 30 Apr 2024 10:13:16 +0000
Message-ID: <307960.patch.1b1c76625134@nixpkgs.nixlore.dev>
In-Reply-To: <307960@nixpkgs.nixlore.dev>
References: <307960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307960/commits/1b1c76625134b91877af8464238c7fbd9a577c42
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tap-to-click defaults to true on upstream since GNOME 46.
https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/-/merge_requests/71
---
 pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
index d853a584a7a4..a9f427450883 100644
--- a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
+++ b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
@@ -31,9 +31,6 @@ let
     document-font-name="Noto Sans 10"
     monospace-font-name="Hack 10"
 
-    [org.gnome.desktop.peripherals.touchpad:Budgie]
-    tap-to-click=true
-
     [org.gnome.desktop.wm.preferences:Budgie]
     titlebar-font="Noto Sans Bold 10"
 
