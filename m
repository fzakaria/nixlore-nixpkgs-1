From: "Julia DeMille" <me@jdemille.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] tmuxPlugins.fpp: unstable-2016-03-08 -> unstable-2024-01-29
Date: Fri, 08 Dec 2023 17:20:07 +0000
Message-ID: <272954.patch.3e25724394f6@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954/commits/3e25724394f63f8b249d2a429ac6ba74de0ebdd5
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Julia DeMille <me@jdemille.com>
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index eaa18aa3a1d0..07a3c53c3285 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -266,12 +266,12 @@ in rec {
 
   fpp = mkTmuxPlugin {
     pluginName = "fpp";
-    version = "unstable-2016-03-08";
+    version = "unstable-2024-01-29";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-fpp";
-      rev = "ca125d5a9c80bb156ac114ac3f3d5951a795c80e";
-      sha256 = "1b89s6mfzifi7s5iwf22w7niddpq28w48nmqqy00dv38z4yga5ws";
+      rev = "878302f228ee14f0fa59717f63743d396b327a21";
+      hash = "sha256-ULBwyqXFjA9YACv2oVbni54O8kXpVIERtxIrC6njrUA=";
     };
     postInstall = ''
       sed -i -e 's|fpp |${pkgs.fpp}/bin/fpp |g' $target/fpp.tmux
