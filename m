From: "ginkogruen" <93037574+ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/protonmail-bridge: fix typo
Date: Tue, 12 Nov 2024 21:02:58 +0000
Message-ID: <355520.patch.aa79218b2c6d@nixpkgs.nixlore.dev>
In-Reply-To: <355520@nixpkgs.nixlore.dev>
References: <355520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355520/commits/aa79218b2c6dea1b70f35636713f17df88a6fa5c
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protonmail-bride's --> protonmail-bridge's
---
 nixos/modules/services/mail/protonmail-bridge.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/protonmail-bridge.nix b/nixos/modules/services/mail/protonmail-bridge.nix
index da58d9731f04..acb216d1cfcf 100644
--- a/nixos/modules/services/mail/protonmail-bridge.nix
+++ b/nixos/modules/services/mail/protonmail-bridge.nix
@@ -18,7 +18,7 @@ in
       type = lib.types.listOf lib.types.path;
       default = [ ];
       example = lib.literalExpression "with pkgs; [ pass gnome-keyring ]";
-      description = "List of derivations to put in protonmail-bride's path.";
+      description = "List of derivations to put in protonmail-bridge's path.";
     };
 
     logLevel = lib.mkOption {
