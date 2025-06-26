From: "Damnjelly" <juinen@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Reordered module-list.nix according to treefmt
Date: Thu, 26 Jun 2025 17:56:12 +0000
Message-ID: <420300.patch.1aa542c0cf01@nixpkgs.nixlore.dev>
In-Reply-To: <420300@nixpkgs.nixlore.dev>
References: <420300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420300/commits/1aa542c0cf01ae3e46c00a5d37fcec17322788c7
X-GitHub-Login: Damnjelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 21830812f670..038ffb1fb5f4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1548,8 +1548,8 @@
   ./services/web-apps/ethercalc.nix
   ./services/web-apps/fediwall.nix
   ./services/web-apps/fider.nix
-  ./services/web-apps/filebrowser.nix
   ./services/web-apps/filebrowser-quantum.nix
+  ./services/web-apps/filebrowser.nix
   ./services/web-apps/filesender.nix
   ./services/web-apps/firefly-iii-data-importer.nix
   ./services/web-apps/firefly-iii.nix
