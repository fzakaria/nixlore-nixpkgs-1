From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] nixos/nufetch: added lib to type call
Date: Wed, 28 May 2025 15:48:59 +0000
Message-ID: <411780.patch.6d1274a55cec@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/6d1274a55cec9363a9e5ad4efbb8282ae1d4fa52
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nufetch/nufetch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
index 099a1fea266d..910e75ec6c08 100644
--- a/nixos/modules/programs/nufetch/nufetch.nix
+++ b/nixos/modules/programs/nufetch/nufetch.nix
@@ -27,7 +27,7 @@ in
   options.programs.nufetch = {
     enable = lib.mkEnableOption "Enable Neofetch with custom options, a command-line utility to display system information.";
     package = lib.mkOption {
-      type = types.package;
+      type = lib.types.package;
       default = pkgs.nufetch-for-nixos-module;
       defaultText = "pkgs.nufetch-for-nixos-module";
       description = "Set version of nufetch package to use.";
