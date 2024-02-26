From: "Mykhailo Nikiforov" <u@xaked.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.dracula: v2.2.0 -> v2.3.0
Date: Mon, 26 Feb 2024 14:39:27 +0000
Message-ID: <291582.patch.632f25be6be2@nixpkgs.nixlore.dev>
In-Reply-To: <291582@nixpkgs.nixlore.dev>
References: <291582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291582/commits/632f25be6be21ea077bd94df90ff563bc3fd4428
X-GitHub-Login: palkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 9e6bf4911342..a742500d0394 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -198,12 +198,12 @@ in rec {
 
   dracula = mkTmuxPlugin rec {
     pluginName = "dracula";
-    version = "2.2.0";
+    version = "2.3.0";
     src = fetchFromGitHub {
       owner = "dracula";
       repo = "tmux";
       rev = "v${version}";
-      sha256 = "9p+KO3/SrASHGtEk8ioW+BnC4cXndYx4FL0T70lKU2w=";
+      sha256 = "IrNDBRopg9lgN5AfeXbhhh+uXiWQD2bjS1sNOgOJsu4=";
     };
     meta = with lib; {
       homepage = "https://draculatheme.com/tmux";
