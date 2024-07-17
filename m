From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/wayland-session: enable xdg.icons
Date: Wed, 17 Jul 2024 13:20:30 +0000
Message-ID: <327913.patch.28f193328608@nixpkgs.nixlore.dev>
In-Reply-To: <327913@nixpkgs.nixlore.dev>
References: <327913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327913/commits/28f193328608e4a3f4bfe65916455e5e446c379d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/wayland-session.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
index 09fb2a5f14b2..18c252794563 100644
--- a/nixos/modules/programs/wayland/wayland-session.nix
+++ b/nixos/modules/programs/wayland/wayland-session.nix
@@ -19,6 +19,8 @@
     xwayland.enable = lib.mkDefault enableXWayland;
   };
 
+  xdg.icons.enable = true;
+
   xdg.portal.wlr.enable = enableWlrPortal;
 
   # Window manager only sessions (unlike DEs) don't handle XDG
