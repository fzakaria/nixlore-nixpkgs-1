From: "Litchi Pi" <litchi.pi@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Update nixos/modules/services/web-apps/firefly-iii-data-importer.nix
Date: Thu, 01 Aug 2024 13:10:31 +0000
Message-ID: <331524.patch.93fb772883d1@nixpkgs.nixlore.dev>
In-Reply-To: <331524@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524/commits/93fb772883d1c793831e4df8db6b64dc6813d7ff
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: MinerSebas <66798382+MinerSebas@users.noreply.github.com>
---
 nixos/modules/services/web-apps/firefly-iii-data-importer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index 8e39b1b040a1..66088c7aaea7 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -14,7 +14,7 @@ in {
     port = lib.mkOption {
       type = lib.types.port;
       default = 9000;
-      description = "Port on which to serve the Mealie service.";
+      description = "Port on which to serve the Firefly-iii Data importer service.";
     };
 
     settings = lib.mkOption {
