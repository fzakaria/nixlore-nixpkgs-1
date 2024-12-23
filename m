From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins.snacks-nvim: skip some modules
Date: Mon, 23 Dec 2024 15:17:36 +0000
Message-ID: <367666.patch.4dec804e5968@nixpkgs.nixlore.dev>
In-Reply-To: <367666@nixpkgs.nixlore.dev>
References: <367666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367666/commits/4dec804e596862fe3de00a0d18605230c19454ed
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 79fb169b536c..4e207e37d882 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2601,14 +2601,19 @@ in
     nvimSkipModule = [
       # Requires setup call first
       "snacks.dashboard"
+      "snacks.debug"
+      "snacks.dim"
       "snacks.git"
+      "snacks.indent"
+      "snacks.input"
       "snacks.lazygit"
       "snacks.notifier"
+      "snacks.scratch"
+      "snacks.scroll"
       "snacks.terminal"
       "snacks.win"
       "snacks.words"
-      "snacks.debug"
-      "snacks.scratch"
+      "snacks.zen"
       # Optional trouble integration
       "trouble.sources.profiler"
     ];
