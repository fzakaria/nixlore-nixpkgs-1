From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-abbr: 5.8.3 -> 6.0.1
Date: Thu, 12 Dec 2024 04:43:55 +0000
Message-ID: <364465.patch.39fb047f2c5c@nixpkgs.nixlore.dev>
In-Reply-To: <364465@nixpkgs.nixlore.dev>
References: <364465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364465/commits/39fb047f2c5ca147cb383fd8ccd4eea21f9eda7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-abbr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-abbr/package.nix b/pkgs/by-name/zs/zsh-abbr/package.nix
index c9e0e9de85f8..6d77150dc57b 100644
--- a/pkgs/by-name/zs/zsh-abbr/package.nix
+++ b/pkgs/by-name/zs/zsh-abbr/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "zsh-abbr";
-  version = "5.8.3";
+  version = "6.0.1";
 
   src = fetchFromGitHub {
     owner = "olets";
     repo = "zsh-abbr";
     rev = "v${version}";
-    hash = "sha256-Kl98S1S4Ds9TF3H1YOjwds38da++/5rpgO/oAfKwRrc=";
+    hash = "sha256-R/SvXnBhjsUw5u4OYWPrJ/9fgGv5s52N/8oAsu1+Gvo=";
   };
 
   strictDeps = true;
