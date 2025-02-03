From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.catppucin: unstable-2024-05-16 -> 2.1.2
Date: Mon, 03 Feb 2025 06:44:16 +0000
Message-ID: <379030.patch.fabd610051af@nixpkgs.nixlore.dev>
In-Reply-To: <379030@nixpkgs.nixlore.dev>
References: <379030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379030/commits/fabd610051afc1c14becb5aa49f2648376b95ddd
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/catppuccin/tmux/releases/tag/v2.1.2
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 70e994389e80..48f077445220 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -89,13 +89,13 @@ in rec {
     };
   };
 
-  catppuccin = mkTmuxPlugin {
+  catppuccin = mkTmuxPlugin rec {
     pluginName = "catppuccin";
-    version = "unstable-2024-05-15";
+    version = "2.1.2";
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "tmux";
-      rev = "697087f593dae0163e01becf483b192894e69e33";
+      rev = "v${version}";
       hash = "sha256-EHinWa6Zbpumu+ciwcMo6JIIvYFfWWEKH1lwfyZUNTo=";
     };
     postInstall = ''
