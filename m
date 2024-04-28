From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_alacritty-theme:_name_=E2=86=92_pname?=
Date: Sun, 28 Apr 2024 16:49:54 +0000
Message-ID: <307504.patch.26540cc2ac43@nixpkgs.nixlore.dev>
In-Reply-To: <307504@nixpkgs.nixlore.dev>
References: <307504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307504/commits/26540cc2ac43fdbd7422f4cd21aee36baaa4a795
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/alacritty-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/alacritty-theme/default.nix b/pkgs/data/themes/alacritty-theme/default.nix
index 4c57f4e90190..27c28cad1430 100644
--- a/pkgs/data/themes/alacritty-theme/default.nix
+++ b/pkgs/data/themes/alacritty-theme/default.nix
@@ -5,7 +5,7 @@
 , ... }:
 
 stdenvNoCC.mkDerivation (self: {
-  name = "alacritty-theme";
+  pname = "alacritty-theme";
   version = "0-unstable-2024-04-24";
 
   src = fetchFromGitHub {
