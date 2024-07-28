From: "figboy9" <figboy9@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] change dataDir
Date: Sun, 28 Jul 2024 05:48:29 +0000
Message-ID: <330585.patch.55a594468a7a@nixpkgs.nixlore.dev>
In-Reply-To: <330585@nixpkgs.nixlore.dev>
References: <330585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330585/commits/55a594468a7a224dfe2a8485bf51ff24d4d90fec
X-GitHub-Login: figboy9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/veilid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
index e5e32d78a245..f04677f1a3cd 100644
--- a/nixos/modules/services/networking/veilid.nix
+++ b/nixos/modules/services/networking/veilid.nix
@@ -2,7 +2,7 @@
 with lib;
 let
   cfg = config.services.veilid;
-  dataDir = "/var/lib/veilid";
+  dataDir = "/var/db/veilid-server";
 
   settingsFormat = pkgs.formats.yaml { };
   configFile = settingsFormat.generate "veilid.yaml" cfg.settings;
