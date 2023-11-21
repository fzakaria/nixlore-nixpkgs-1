From: =?utf-8?q?Ond=C5=99ej_Hlu=C5=A1i=C4=8Dka?= <ondrej@hlusicka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.neotest: fix typo in overrides
Date: Tue, 21 Nov 2023 21:34:33 +0000
Message-ID: <269063.patch.c6a790b2dab8@nixpkgs.nixlore.dev>
In-Reply-To: <269063@nixpkgs.nixlore.dev>
References: <269063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269063/commits/c6a790b2dab8607b5b4f7cce59681a0d01a14d95
X-GitHub-Login: ohlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a27f8650f425..ce74644b951e 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -847,7 +847,7 @@ self: super: {
     dependencies = with self; [ plenary-nvim ];
   };
 
-  neotest = super.neorg.overrideAttrs {
+  neotest = super.neotest.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
   };
 
