From: "Peanutbother" <6437182+peanutbother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update ice-bar package version
Date: Tue, 15 Oct 2024 17:03:35 +0000
Message-ID: <348830.patch.4720e694d6f6@nixpkgs.nixlore.dev>
In-Reply-To: <348830@nixpkgs.nixlore.dev>
References: <348830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348830/commits/4720e694d6f632652aa32ae222f2afa7e2b5a074
X-GitHub-Login: peanutbother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/ice-bar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/ice-bar/package.nix b/pkgs/by-name/ic/ice-bar/package.nix
index 95b1170f2a85..59f530a70f09 100644
--- a/pkgs/by-name/ic/ice-bar/package.nix
+++ b/pkgs/by-name/ic/ice-bar/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ice-bar";
-  version = "0.9.0";
+  version = "0.11.10";
 
   src = fetchurl {
     url = "https://github.com/jordanbaird/Ice/releases/download/${finalAttrs.version}/Ice.zip";
-    hash = "sha256-MvkJRP8Stz9VIK3vBnWezVKq2KkPfUa/NUBxJtYzHhU=";
+    hash = "sha256-u4sqBz+D2aQbcF1KJyuoJCYUh8xJdA6lb63Y0ZsEL9M=";
   };
 
   sourceRoot = ".";
