From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.cord-nvim: add GaetanLepage as maintainer
Date: Sun, 30 Mar 2025 14:52:25 +0000
Message-ID: <394629.patch.bab2a9f58718@nixpkgs.nixlore.dev>
In-Reply-To: <394629@nixpkgs.nixlore.dev>
References: <394629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394629/commits/bab2a9f58718678a8ca9cab6d3f8250604bd31c1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/cord-nvim/default.nix      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index d21a8eb086fb..7b48ef9f427d 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -67,5 +67,6 @@ vimUtils.buildVimPlugin {
     homepage = "https://github.com/vyfor/cord.nvim";
     license = lib.licenses.asl20;
     changelog = "https://github.com/vyfor/cord.nvim/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
