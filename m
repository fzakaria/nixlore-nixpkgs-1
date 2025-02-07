From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entr: 5.6 -> 5.7
Date: Fri, 07 Feb 2025 13:10:58 +0000
Message-ID: <380087.patch.eae349ff91aa@nixpkgs.nixlore.dev>
In-Reply-To: <380087@nixpkgs.nixlore.dev>
References: <380087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380087/commits/eae349ff91aadd51d00c44c1a4b19a2238f619ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/entr/package.nix b/pkgs/by-name/en/entr/package.nix
index 571557c7b75a..810426a1ea58 100644
--- a/pkgs/by-name/en/entr/package.nix
+++ b/pkgs/by-name/en/entr/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "entr";
-  version = "5.6";
+  version = "5.7";
 
   src = fetchurl {
     url = "https://eradman.com/entrproject/code/entr-${version}.tar.gz";
-    hash = "sha256-AiK435KNO1o7UZTWPn3gmFM+BBkNnZoVS5JsbB+d0U4=";
+    hash = "sha256-kMXZQ4IMcM7zfrQaOCpupPXdf9le/vE7K1Ug0yD10Gc=";
   };
 
   postPatch = ''
