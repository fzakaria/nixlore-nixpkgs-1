From: "uima" <43342441+uimataso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: fix the updated version from 2024-08-25 to 2024-08-26
Date: Sun, 01 Sep 2024 11:57:57 +0000
Message-ID: <338786.patch.921e8400dc7d@nixpkgs.nixlore.dev>
In-Reply-To: <338786@nixpkgs.nixlore.dev>
References: <338786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338786/commits/921e8400dc7dcc3b716e32bdd9ddcba1dede0e55
X-GitHub-Login: uimataso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the timezone, I misread the upstream commit as 2024-08-26, but it actually is 2024-08-25
---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 059e3762bbbe..ea08f49dd4e4 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -216,7 +216,7 @@ in rec {
 
   extrakto = mkTmuxPlugin {
     pluginName = "extrakto";
-    version = "0-unstable-2024-08-26";
+    version = "0-unstable-2024-08-25";
     src = fetchFromGitHub {
       owner = "laktak";
       repo = "extrakto";
