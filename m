From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fake change to neovim
Date: Sat, 25 Nov 2023 00:03:24 +0000
Message-ID: <269753.patch.0ba5c96f3a35@nixpkgs.nixlore.dev>
In-Reply-To: <269753@nixpkgs.nixlore.dev>
References: <269753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269753/commits/0ba5c96f3a35fbcfb2c5ed795bbb842526f894e8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index e183799d853a..b1dd84ae201e 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -83,7 +83,7 @@ in
       # introduce a system-wide rplugin.vim in addition to the user one
       # necessary so that nix can handle `UpdateRemotePlugins` for the plugins
       # it installs. See https://github.com/neovim/neovim/issues/9413.
-      ./system_rplugin_manifest.patch
+      # ./system_rplugin_manifest.patch
     ];
 
     dontFixCmake = true;
