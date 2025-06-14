From: "deng232" <78670850+deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] Update nixos/modules/services/networking/proxy-ns.nix
Date: Sat, 14 Jun 2025 02:01:19 +0000
Message-ID: <416571.patch.175dd04752f9@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/175dd04752f96ee321af49064e559b785fcf9d26
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 nixos/modules/services/networking/proxy-ns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index e4d19a59846a..2b703b5504e8 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -7,7 +7,7 @@
 let
 
   cfg = config.services.proxy-ns;
-  config_path = pkgs.writeTextFile {
+  configFormat = pkgs.formats.json { };
     name = "config.json";
     text = builtins.toJSON cfg.config;
   };
