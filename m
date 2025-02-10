From: "Jeroen Leeuwestein" <jeroen@lwstn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ebusd: change default configpath
Date: Mon, 10 Feb 2025 21:10:03 +0000
Message-ID: <380997.patch.c842beea8f5e@nixpkgs.nixlore.dev>
In-Reply-To: <380997@nixpkgs.nixlore.dev>
References: <380997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380997/commits/c842beea8f5ef7dbe141ae66a1e21dacb638952c
X-GitHub-Login: jleeuwes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old web service at cfg.ebusd.eu (https and http) is at its end of life and
will be shutdown soon.
---
 nixos/modules/services/home-automation/ebusd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/ebusd.nix b/nixos/modules/services/home-automation/ebusd.nix
index b37c8bd2feae..3b98408ec9cc 100644
--- a/nixos/modules/services/home-automation/ebusd.nix
+++ b/nixos/modules/services/home-automation/ebusd.nix
@@ -49,7 +49,7 @@ in
 
     configpath = lib.mkOption {
       type = lib.types.str;
-      default = "https://cfg.ebusd.eu/";
+      default = "https://ebus.github.io/";
       description = ''
         Directory to read CSV config files from. This can be a local folder or a URL.
       '';
