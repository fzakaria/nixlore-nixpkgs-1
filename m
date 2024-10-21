From: =?utf-8?q?Fausto_N=C3=BA=C3=B1ez_Alberro?= <fausto.nunez@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.yank: unstable-2021-06-20 -> unstable-2023-07-19
Date: Mon, 21 Oct 2024 20:47:08 +0000
Message-ID: <350342.patch.c8079443e409@nixpkgs.nixlore.dev>
In-Reply-To: <350342@nixpkgs.nixlore.dev>
References: <350342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350342/commits/c8079443e4098222e3492bd28f00d68eda7a7bcd
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only change is https://github.com/tmux-plugins/tmux-yank/commit/67526eff8289085fb0cd7d4584f2e207499f2b21
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index d1a5995f591e..5dd73932e625 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -864,12 +864,12 @@ in rec {
 
   yank = mkTmuxPlugin {
     pluginName = "yank";
-    version = "unstable-2021-06-20";
+    version = "unstable-2023-07-19";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-yank";
-      rev = "1b1a436e19f095ae8f825243dbe29800a8acd25c";
-      sha256 = "hRvkBf+YrWycecnDixAsD4CAHg3KsioomfJ/nLl5Zgs=";
+      rev = "acfd36e4fcba99f8310a7dfb432111c242fe7392";
+      sha256 = "sha256-/5HPaoOx2U2d8lZZJo5dKmemu6hKgHJYq23hxkddXpA=";
     };
   };
 
