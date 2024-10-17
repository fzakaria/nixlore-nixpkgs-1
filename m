From: "miyu" <tommybice1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/by-name/ni/nixedit/package.nix
Date: Thu, 17 Oct 2024 00:13:27 +0000
Message-ID: <349169.patch.e55cd4e8abd1@nixpkgs.nixlore.dev>
In-Reply-To: <349169@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169/commits/e55cd4e8abd14630465ed9bb933635c9593619b5
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/by-name/ni/nixedit/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
index 3cc033eceae5..877c3ad5c5f0 100644
--- a/pkgs/by-name/ni/nixedit/package.nix
+++ b/pkgs/by-name/ni/nixedit/package.nix
@@ -59,10 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installCheckPhase = ''
-    if ! uname -a | grep "NixOS" > /dev/null; then
-      echo "This package can only be installed on NixOS."
-      exit 1
-    fi
 
     $out/bin/nixedit --help > /dev/null
   '';
