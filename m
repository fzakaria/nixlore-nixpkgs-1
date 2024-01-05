From: "Maxine Aubrey" <max@ine.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome: don't include gnome-themes-extra by default
Date: Fri, 05 Jan 2024 14:44:28 +0000
Message-ID: <278941.patch.c3d027f9ce27@nixpkgs.nixlore.dev>
In-Reply-To: <278941@nixpkgs.nixlore.dev>
References: <278941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278941/commits/c3d027f9ce27bdcc186f7c0330f96b47892c24d7
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved gnome-themes-extra to world 3 years ago
https://gitlab.gnome.org/GNOME/gnome-build-meta/-/commit/8b1708c38bea2d11eaed8a7c38174130dc5429b2
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 20eca7746447..2cf9bc2eac37 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -449,7 +449,6 @@ in
             gnome-color-manager
             gnome-control-center
             gnome-shell-extensions
-            gnome-themes-extra
             pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
             pkgs.gnome-user-docs
             pkgs.orca
