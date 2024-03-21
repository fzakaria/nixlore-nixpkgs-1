From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mihomo: add example for cfg.webui
Date: Thu, 21 Mar 2024 13:48:01 +0000
Message-ID: <297721.patch.cf14828d15a4@nixpkgs.nixlore.dev>
In-Reply-To: <297721@nixpkgs.nixlore.dev>
References: <297721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297721/commits/cf14828d15a4344e7cbf6b0c5ed5a3769dc597ed
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mihomo.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
index 312530caeaad..d4bb10496279 100644
--- a/nixos/modules/services/networking/mihomo.nix
+++ b/nixos/modules/services/networking/mihomo.nix
@@ -25,6 +25,7 @@ in
     webui = lib.mkOption {
       default = null;
       type = lib.types.nullOr lib.types.path;
+      example = lib.literalExpression "pkgs.metacubexd";
       description = ''
         Local web interface to use.
 
