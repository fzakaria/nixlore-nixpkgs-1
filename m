From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] polylux2pdfpc: update github owner to new org
Date: Wed, 05 Feb 2025 13:05:08 +0000
Message-ID: <379603.patch.9f2b7c359661@nixpkgs.nixlore.dev>
In-Reply-To: <379603@nixpkgs.nixlore.dev>
References: <379603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379603/commits/9f2b7c3596619befc64a50d8198ee5f30d3b975b
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream repository has moved
---
 pkgs/by-name/po/polylux2pdfpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polylux2pdfpc/package.nix b/pkgs/by-name/po/polylux2pdfpc/package.nix
index 99eea57f3d89..a2d535413c53 100644
--- a/pkgs/by-name/po/polylux2pdfpc/package.nix
+++ b/pkgs/by-name/po/polylux2pdfpc/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
   version = "0.4.0";
 
   src = fetchFromGitHub {
-    owner = "andreasKroepelin";
+    owner = "polylux-typ";
     repo = "polylux";
     rev = "v${version}";
     sparseCheckout = [ dirname ];
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Tool to make pdfpc interpret slides created by polylux correctly";
-    homepage = "https://github.com/andreasKroepelin/polylux/tree/main/pdfpc-extractor";
+    homepage = "https://github.com/polylux-typ/polylux/tree/main/pdfpc-extractor";
     license = licenses.mit;
     mainProgram = "polylux2pdfpc";
     maintainers = [ maintainers.diogotcorreia ];
