From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.gitlab-vim: unstable-2025-01-23 -> 0.1.1
Date: Mon, 10 Feb 2025 17:29:53 +0000
Message-ID: <380950.patch.390fecc61dfa@nixpkgs.nixlore.dev>
In-Reply-To: <380950@nixpkgs.nixlore.dev>
References: <380950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380950/commits/390fecc61dfac0bc690f205568fd5f5f971e23af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/gitlab-vim/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix
index e8908af5bf8e..58eb2a7fabff 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix
@@ -6,7 +6,7 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "gitlab.vim";
-  version = "unstable-2025-01-23";
+  version = "0.1.1";
 
   src = fetchFromGitLab {
     owner = "gitlab-org/editor-extensions";
