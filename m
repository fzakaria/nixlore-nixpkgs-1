From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/fzf: remove lib.mdDoc (no-op)
Date: Wed, 10 Apr 2024 20:35:45 +0000
Message-ID: <303201.patch.01b278d75a26@nixpkgs.nixlore.dev>
In-Reply-To: <303201@nixpkgs.nixlore.dev>
References: <303201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303201/commits/01b278d75a264f2310e6125fc5d636dbda9ce698
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index 21feef293150..e4c17b6ea3c2 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -19,7 +19,7 @@ in
   ];
 
   options = {
-    programs.fzf.enable = mkEnableOption (mdDoc "fuzzy completion with fzf and keybindings");
+    programs.fzf.enable = mkEnableOption "fuzzy completion with fzf and keybindings";
   };
 
   config = mkIf cfg.enable {
