From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.clangd_extensions-nvim: unstable-2025-10-05 -> 0-unstable-2025-01-27
Date: Fri, 30 May 2025 16:19:05 +0000
Message-ID: <412402.patch.849d9e13df8a@nixpkgs.nixlore.dev>
In-Reply-To: <412402@nixpkgs.nixlore.dev>
References: <412402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412402/commits/849d9e13df8a3af5fe3cdbb2df5d71673a30d62a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../non-generated/clangd_extensions-nvim/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/clangd_extensions-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/clangd_extensions-nvim/default.nix
index 8a7712cd36c9..5f998af8c27e 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/clangd_extensions-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/clangd_extensions-nvim/default.nix
@@ -6,13 +6,13 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "clangd_extensions.nvim";
-  version = "unstable-2024-10-05";
+  version = "0-unstable-2025-01-27";
 
   src = fetchFromSourcehut {
     owner = "~p00f";
     repo = "clangd_extensions.nvim";
-    rev = "8f7b72100883e0e34400d9518d40a03f21e4d0a6";
-    hash = "sha256-N2YPu2Oa5KBkL8GSp9Al+rxhtNgu7YtxtMuy5BIcnOY=";
+    rev = "db28f29be928d18cbfb86fbfb9f83f584f658feb";
+    hash = "sha256-XdA638W0Zb85v5uAUNpvUiiQXGKOM2xykD2ClLk8Qpo=";
   };
 
   passthru.updateScript = nix-update-script { };
