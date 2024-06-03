From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: drop console.keyMap
Date: Mon, 03 Jun 2024 19:06:30 +0000
Message-ID: <316999.patch.c3ed7a69e944@nixpkgs.nixlore.dev>
In-Reply-To: <316999@nixpkgs.nixlore.dev>
References: <316999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316999/commits/c3ed7a69e9441c18d213894060ce2e59e52db992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already set by console.useXkbConfig and causes a conflict
---
 nixos/modules/installer/tools/tools.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 7f16b97440c1..8854a6350c80 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -162,7 +162,6 @@ in
         # i18n.defaultLocale = "en_US.UTF-8";
         # console = {
         #   font = "Lat2-Terminus16";
-        #   keyMap = "us";
         #   useXkbConfig = true; # use xkb.options in tty.
         # };
 
