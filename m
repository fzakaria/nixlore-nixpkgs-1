From: "Mason Mackaman" <masondeanm@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gruvbox-community: 2025-04-21 -> 2025-05-08
Date: Fri, 09 May 2025 18:04:47 +0000
Message-ID: <405667.patch.5c1b6991585b@nixpkgs.nixlore.dev>
In-Reply-To: <405667@nixpkgs.nixlore.dev>
References: <405667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405667/commits/5c1b6991585bd90054b049b4225827b295154976
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This incorporates the fix for the status line in Neovim 0.11.
https://github.com/gruvbox-community/gruvbox/pull/198
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 069972b55c15..c336af1ac167 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5544,12 +5544,12 @@ final: prev: {
 
   gruvbox-community = buildVimPlugin {
     pname = "gruvbox-community";
-    version = "2025-04-21";
+    version = "2025-05-08";
     src = fetchFromGitHub {
       owner = "gruvbox-community";
       repo = "gruvbox";
-      rev = "c2e10b3eff61ae96a27d741150e5fbcb2dd9c5b0";
-      sha256 = "1gg1acf6q6rgz0jksk1klxn84ka6qz6kgr3g1ibvfzv604q994g4";
+      rev = "365d399948022e187aa74dc86c0e2b88156551fe";
+      sha256 = "1zvm8innmibjz9msjhlzn2b6bcfbkc67fjiknyjn99i1idvm3mkj";
     };
     meta.homepage = "https://github.com/gruvbox-community/gruvbox/";
     meta.hydraPlatforms = [ ];
