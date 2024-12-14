From: "humemm" <75555696+humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] avante-nvim: fix pname bug
Date: Sat, 14 Dec 2024 22:59:55 +0000
Message-ID: <365261.patch.5f74a1adcadd@nixpkgs.nixlore.dev>
In-Reply-To: <365261@nixpkgs.nixlore.dev>
References: <365261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365261/commits/5f74a1adcadd93cb0fc3ec1fe31d2e3256c0c9dc
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/avante-nvim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
index 99c705feb3bd..d9280f5056b5 100644
--- a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
@@ -42,7 +42,7 @@ let
   };
 in
 vimUtils.buildVimPlugin {
-  pname = "avante-nvim";
+  pname = "avante.nvim";
   inherit version src;
 
   dependencies = with vimPlugins; [
