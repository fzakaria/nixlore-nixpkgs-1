From: =?utf-8?q?Tim_H=C3=A4ring?= <tim.haering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/aria2: fix missing default
Date: Sat, 15 Jun 2024 11:30:34 +0000
Message-ID: <320035.patch.7a7060c5bfae@nixpkgs.nixlore.dev>
In-Reply-To: <320035@nixpkgs.nixlore.dev>
References: <320035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320035/commits/7a7060c5bfae66ea06439f139ae8361f46e2bc35
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 22d59f64163a..f0d5c5c8a21e 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -71,6 +71,7 @@ in
 
           [0]: https://aria2.github.io/manual/en/html/aria2c.html#synopsis
         '';
+        default = { };
         type = lib.types.submodule {
           freeformType = with lib.types; attrsOf (oneOf [ bool int float singleLineStr ]);
           options = {
