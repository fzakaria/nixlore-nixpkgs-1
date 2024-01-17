From: "williamhsieh" <williamhsieh@synology.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: tmux-plugins binary path
Date: Wed, 17 Jan 2024 03:57:47 +0000
Message-ID: <281454.patch.d09e454114b2@nixpkgs.nixlore.dev>
In-Reply-To: <281454@nixpkgs.nixlore.dev>
References: <281454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281454/commits/d09e454114b2930f847ea9337f7e0b12a8103fdf
X-GitHub-Login: WilliamHsieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 8fa8f654d76b..2490fada2233 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -243,7 +243,7 @@ in rec {
   };
 
   fingers = mkTmuxPlugin rec {
-    pluginName = "fingers";
+    pluginName = "tmux-fingers";
     rtpFilePath = "load-config.tmux";
     version = "2.1.1";
     src = fetchFromGitHub {
