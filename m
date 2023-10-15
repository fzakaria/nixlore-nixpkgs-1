From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] budgiePlugins.budgie-media-player-applet: Update version per `pkgs/README.md`
Date: Sun, 15 Oct 2023 05:07:30 +0000
Message-ID: <261152.patch.22e940c57d20@nixpkgs.nixlore.dev>
In-Reply-To: <261152@nixpkgs.nixlore.dev>
References: <261152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261152/commits/22e940c57d201b16d5e4b83428083029faf702f0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/NixOS/nixpkgs/tree/7772552/pkgs#package-naming
ref: https://github.com/zalesyc/budgie-media-player-applet/releases/tag/v1.0.0
---
 .../budgie/plugins/budgie-media-player-applet/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/budgie/plugins/budgie-media-player-applet/default.nix b/pkgs/desktops/budgie/plugins/budgie-media-player-applet/default.nix
index ffa7669c692d..ae3a44f22fd0 100644
--- a/pkgs/desktops/budgie/plugins/budgie-media-player-applet/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-media-player-applet/default.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "budgie-media-player-applet";
-  version = "unstable-2023-12-31";
+  version = "1.0.0-unstable-2023-12-31";
 
   src = fetchFromGitHub {
     owner = "zalesyc";
