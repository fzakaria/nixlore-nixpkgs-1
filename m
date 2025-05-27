From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dwm-status: add maintainer gepbird
Date: Tue, 27 May 2025 17:03:06 +0000
Message-ID: <411463.patch.834d6bd5fca2@nixpkgs.nixlore.dev>
In-Reply-To: <411463@nixpkgs.nixlore.dev>
References: <411463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411463/commits/834d6bd5fca28202cd5d6b1966000dbfce04c6a4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/dwm/dwm-status.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/dwm/dwm-status.nix b/pkgs/applications/window-managers/dwm/dwm-status.nix
index 385485fafbed..0da73c866772 100644
--- a/pkgs/applications/window-managers/dwm/dwm-status.nix
+++ b/pkgs/applications/window-managers/dwm/dwm-status.nix
@@ -67,7 +67,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Gerschtli/dwm-status";
     changelog = "https://github.com/Gerschtli/dwm-status/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ gerschtli ];
+    maintainers = with lib.maintainers; [
+      gepbird
+      gerschtli
+    ];
     mainProgram = "dwm-status";
     platforms = lib.platforms.linux;
   };
