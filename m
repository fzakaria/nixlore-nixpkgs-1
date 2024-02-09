From: "Ollie Relph" <ollie+github@relph.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/ad/adr-tools/package.nix
Date: Fri, 09 Feb 2024 12:40:31 +0000
Message-ID: <287479.patch.ae6f51f10c97@nixpkgs.nixlore.dev>
In-Reply-To: <287479@nixpkgs.nixlore.dev>
References: <287479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287479/commits/ae6f51f10c9727de449138c8ac63605f5792f896
X-GitHub-Login: BBB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Abdullah Imad  <me@imad.nyc>
---
 pkgs/by-name/ad/adr-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adr-tools/package.nix b/pkgs/by-name/ad/adr-tools/package.nix
index 4dfb30d2660c..1dc28667be12 100644
--- a/pkgs/by-name/ad/adr-tools/package.nix
+++ b/pkgs/by-name/ad/adr-tools/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   sourceRoot = "${pname}-${version}/src";
 
   postInstall = ''
-    mkdir -p $out/
-    cp -r ./* $out/
+    mkdir -p $out/bin
+    cp -r ./* $out/bin
   '';
 
   meta = with lib; {
