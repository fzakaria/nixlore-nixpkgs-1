From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terminfo: add alacritty-graphics to list of terminfos
Date: Mon, 09 Jun 2025 15:53:30 +0000
Message-ID: <415350.patch.23b7421d882d@nixpkgs.nixlore.dev>
In-Reply-To: <415350@nixpkgs.nixlore.dev>
References: <415350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415350/commits/23b7421d882d6f8d09944707bb9b07a98d321225
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alacritty-graphics also ships terminfo now and needs to be on
the list for enableAllTerminfo.
---
 nixos/modules/config/terminfo.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index f38bc20db076..7880575cef68 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -41,6 +41,7 @@
         with pkgs.pkgsBuildBuild;
         [
           alacritty
+          alacritty-graphics
           contour
           foot
           ghostty
