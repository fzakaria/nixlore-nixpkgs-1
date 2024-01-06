From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins.vim-go: remove gocode from binPath
Date: Sat, 06 Jan 2024 18:52:33 +0000
Message-ID: <279217.patch.ff4dd0e56292@nixpkgs.nixlore.dev>
In-Reply-To: <279217@nixpkgs.nixlore.dev>
References: <279217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279217/commits/ff4dd0e56292a45b34217b2f9a27d50e1d3ec5e1
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 73fdb754bb39..6e2f6d860fcf 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -97,7 +97,6 @@
 , errcheck
 , go-motion
 , go-tools
-, gocode
 , gocode-gomod
 , godef
 , gogetdoc
@@ -1513,7 +1512,6 @@
         errcheck
         go-motion
         go-tools # contains staticcheck
-        gocode
         gocode-gomod
         godef
         gogetdoc
