From: "Lucas Chaim" <lpchaim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix trailing whitespace
Date: Fri, 05 Jan 2024 17:17:33 +0000
Message-ID: <278965.patch.fef95165fe8a@nixpkgs.nixlore.dev>
In-Reply-To: <278965@nixpkgs.nixlore.dev>
References: <278965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278965/commits/fef95165fe8a06a5552cbf453df2403674188dfe
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 67943015ca07..a2ee5a0438fe 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -53,7 +53,7 @@ let
     if cfg.environmentFiles == []
     then staticConfigFile
     else "/run/traefik/config.toml";
-  finalDynamicConfigFile = 
+  finalDynamicConfigFile =
     if cfg.environmentFiles == []
     then dynamicConfigFile
     else "/run/traefik/dynamic_config.toml";
