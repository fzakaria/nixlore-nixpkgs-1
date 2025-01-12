From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter: remove explicit nvimRequireCheck
Date: Sun, 12 Jan 2025 22:40:03 +0000
Message-ID: <373305.patch.c4e01e26fc0f@nixpkgs.nixlore.dev>
In-Reply-To: <373305@nixpkgs.nixlore.dev>
References: <373305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373305/commits/c4e01e26fc0f406f66f91caef5c0b67d6702720c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index ef1fd6363c71..57bf27cfa5d1 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -157,5 +157,4 @@ in
       license = licenses.asl20;
       maintainers = with maintainers; [ figsoda ];
     };
-  nvimRequireCheck = "nvim-treesitter";
 }
