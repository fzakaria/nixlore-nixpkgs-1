From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts-cjk-serif: 2.002 -> 2.003
Date: Fri, 09 Aug 2024 05:21:54 +0000
Message-ID: <333370.patch.fb5c061ea795@nixpkgs.nixlore.dev>
In-Reply-To: <333370@nixpkgs.nixlore.dev>
References: <333370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333370/commits/fb5c061ea79517ffce7bd3e699477e89b1719c57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-cjk-serif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
index d9fddcc684c4..8fbc05ff269c 100644
--- a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
+++ b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "noto-fonts-cjk-serif";
-  version = "2.002";
+  version = "2.003";
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "noto-cjk";
     rev = "Serif${version}";
-    hash = "sha256-GLjpTAiHfygj1J4AdUVDJh8kykkFOglq+h4kyat5W9s=";
+    hash = "sha256-E+Ic7XhomI6cUa+q77gQvMlaLvy+vgTq4NJ58/nPZtk=";
     sparseCheckout = [ "Serif/Variable/OTC" ];
   };
 
