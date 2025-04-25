From: "Stefan Kranich" <mail@stefankranich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmuxPlugins.vim-tmux-navigator: unstable-2022-08-21 -> unstable-2025-04-25
Date: Fri, 25 Apr 2025 13:06:04 +0000
Message-ID: <401748.patch.4aca7fda1d31@nixpkgs.nixlore.dev>
In-Reply-To: <401748@nixpkgs.nixlore.dev>
References: <401748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401748/commits/4aca7fda1d310311527a3ceef58af08eb5f58d95
X-GitHub-Login: kranich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 8cc8f8200cd5..dd437cc3f75b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -995,11 +995,11 @@ in
   vim-tmux-navigator = mkTmuxPlugin {
     pluginName = "vim-tmux-navigator";
     rtpFilePath = "vim-tmux-navigator.tmux";
-    version = "unstable-2022-08-21";
+    version = "unstable-2025-04-25";
     src = fetchFromGitHub {
       owner = "christoomey";
       repo = "vim-tmux-navigator";
-      rev = "afb45a55b452b9238159047ce7c6e161bd4a9907";
+      rev = "33afa80db65113561dc53fa732b7f5e53d5ecfd0";
       hash = "sha256-8A+Yt9uhhAP76EiqUopE8vl7/UXkgU2x000EOcF7pl0=";
     };
   };
