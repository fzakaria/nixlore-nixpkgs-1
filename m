From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replay-sorcery: 0.5.0 -> 0.6.0
Date: Tue, 16 Jul 2024 05:38:41 +0000
Message-ID: <327566.patch.e85ec7d3d197@nixpkgs.nixlore.dev>
In-Reply-To: <327566@nixpkgs.nixlore.dev>
References: <327566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327566/commits/e85ec7d3d197d43613841868bd357d4a158d9186
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/replay-sorcery/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/video/replay-sorcery/default.nix b/pkgs/tools/video/replay-sorcery/default.nix
index 151ceda8b73c..8846593a1318 100644
--- a/pkgs/tools/video/replay-sorcery/default.nix
+++ b/pkgs/tools/video/replay-sorcery/default.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation rec {
   pname = "replay-sorcery";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "matanui159";
     repo = "ReplaySorcery";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-HPkSOwfwcg4jLUzKfqdXgLu7mgD5H4wb9d2BrqWQeHc=";
+    hash = "sha256-MxsEoWA+NArkaOeMg2birOWxzrZaNNoxoSoNHRGT094=";
   };
 
   patches = [
