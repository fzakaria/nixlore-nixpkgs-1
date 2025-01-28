From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimRequireCheckHook: improve error message
Date: Tue, 28 Jan 2025 08:32:44 +0000
Message-ID: <377507.patch.d2e2d6c06a64@nixpkgs.nixlore.dev>
In-Reply-To: <377507@nixpkgs.nixlore.dev>
References: <377507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377507/commits/d2e2d6c06a64d06535c657d53f6952c5c91afa09
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/neovim-require-check-hook.sh             | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
index 242db546e766..6ed6092b1ff9 100644
--- a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
+++ b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
@@ -107,6 +107,7 @@ print_summary() {
         for module in "${failed_modules[@]}"; do
             echo -e "  ${RED}- $module${NC}"
         done
+        echo -e "\n${RED}Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check${NC}"
     fi
     echo "======================================================"
 
