From: "Julia DeMille" <me@jdemille.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] tmuxPlugins.battery: unstable-2019-07-04 -> unstable-2023-12-01
Date: Fri, 08 Dec 2023 17:20:00 +0000
Message-ID: <272954.patch.27eb51fedc9f@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954/commits/27eb51fedc9ff3a1f20955d9874fec9c06cf1811
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Julia DeMille <me@jdemille.com>
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 167fe8f9475c..c08d584e5273 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -54,12 +54,12 @@ in rec {
 
   battery = mkTmuxPlugin {
     pluginName = "battery";
-    version = "unstable-2019-07-04";
+    version = "unstable-2023-12-01";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-battery";
-      rev = "f8b8e8451990365e0c98c38c184962e4f83b793b";
-      sha256 = "1bhdzsx3kdjqjmm1q4j8937lrpkzf71irr3fqhdbddsghwrrmwim";
+      rev = "48fae59ba4503cf345d25e4e66d79685aa3ceb75";
+      hash = "sha256-yKMTuRiNnGC3tAbZeWzMEudzhBSJhji8sZh96rFxpb8=";
     };
   };
 
