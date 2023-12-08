From: "Julia DeMille" <me@jdemille.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] tmuxPlugins.jump: 2020-06-26 -> unstable-2023-05-09
Date: Fri, 08 Dec 2023 17:20:10 +0000
Message-ID: <272954.patch.986b2d5e973e@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954/commits/986b2d5e973e55aeabe53a9e07cf44fb5e67867a
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Julia DeMille <me@jdemille.com>
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 0f304a8f45e4..75342fd17da7 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -330,13 +330,13 @@ in rec {
 
   jump = mkTmuxPlugin {
     pluginName = "jump";
-    version = "2020-06-26";
+    version = "unstable-2023-05-09";
     rtpFilePath = "tmux-jump.tmux";
     src = fetchFromGitHub {
       owner = "schasse";
       repo = "tmux-jump";
-      rev = "416f613d3eaadbe1f6f9eda77c49430527ebaffb";
-      sha256 = "1xbzdyhsgaq2in0f8f491gwjmx6cxpkf2c35d2dk0kg4jfs505sz";
+      rev = "2ff4940f043cd4ad80fa25c6efa33063fb3b386b";
+      hash = "sha256-zgFQKQgESThZGoLRjqZGjxeu/C0HMduUOr7jcgELM7s=";
     };
     postInstall = ''
       sed -i -e 's|ruby|${pkgs.ruby}/bin/ruby|g' $target/scripts/tmux-jump.sh
