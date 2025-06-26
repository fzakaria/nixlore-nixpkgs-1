From: "Damnjelly" <juinen@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add filebrowser-quantum module to module-list imports
Date: Thu, 26 Jun 2025 17:56:11 +0000
Message-ID: <420300.patch.3c2407b900a0@nixpkgs.nixlore.dev>
In-Reply-To: <420300@nixpkgs.nixlore.dev>
References: <420300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420300/commits/3c2407b900a0e13555b54057581e8627dd0a4fdd
X-GitHub-Login: Damnjelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9e22b7f5f32b..21830812f670 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1549,6 +1549,7 @@
   ./services/web-apps/fediwall.nix
   ./services/web-apps/fider.nix
   ./services/web-apps/filebrowser.nix
+  ./services/web-apps/filebrowser-quantum.nix
   ./services/web-apps/filesender.nix
   ./services/web-apps/firefly-iii-data-importer.nix
   ./services/web-apps/firefly-iii.nix
