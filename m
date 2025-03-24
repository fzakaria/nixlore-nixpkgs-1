From: "takac" <takac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.rainbow_csv: init at 2024-07-05
Date: Mon, 24 Mar 2025 10:33:09 +0000
Message-ID: <392674.patch.90ccfa5e7158@nixpkgs.nixlore.dev>
In-Reply-To: <392674@nixpkgs.nixlore.dev>
References: <392674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392674/commits/90ccfa5e7158d762e32c2e83cadf9677b2f500a2
X-GitHub-Login: takac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e567266349b1..4421b99f77fc 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12076,6 +12076,19 @@ final: prev:
     meta.hydraPlatforms = [ ];
   };
 
+  rainbow_csv = buildVimPlugin {
+    pname = "rainbow_csv";
+    version = "2024-07-05";
+    src = fetchFromGitHub {
+      owner = "mechatroner";
+      repo = "rainbow_csv";
+      rev = "3dbbfd7d17536aebfb80f571255548495574c32b";
+      sha256 = "0zdhk1fhjdqsi9zlmhdnasg2kxik3lh3kpq7w1hmyf5z3dsmbzv5";
+    };
+    meta.homepage = "https://github.com/mechatroner/rainbow_csv/";
+    meta.hydraPlatforms = [ ];
+  };
+
   rainbow_parentheses-vim = buildVimPlugin {
     pname = "rainbow_parentheses.vim";
     version = "2013-03-05";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index b5ac5a364d9e..8130084d3dad 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -926,6 +926,7 @@ https://github.com/stefandtw/quickfix-reflector.vim/,,
 https://github.com/dannyob/quickfixstatus/,,
 https://github.com/jbyuki/quickmath.nvim/,HEAD,
 https://github.com/luochen1990/rainbow/,,
+https://github.com/mechatroner/rainbow_csv/,HEAD,
 https://github.com/kien/rainbow_parentheses.vim/,,
 https://github.com/vim-scripts/random.vim/,,
 https://github.com/winston0410/range-highlight.nvim/,,
