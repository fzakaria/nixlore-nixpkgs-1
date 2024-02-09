From: "Ollie Relph" <ollie+github@relph.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/ad/adr-tools/package.nix
Date: Fri, 09 Feb 2024 12:40:30 +0000
Message-ID: <287479.patch.507e8ba87b73@nixpkgs.nixlore.dev>
In-Reply-To: <287479@nixpkgs.nixlore.dev>
References: <287479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287479/commits/507e8ba87b73e3112c4b1d380a14bb16ce7b975f
X-GitHub-Login: BBB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Abdullah Imad  <me@imad.nyc>
---
 pkgs/by-name/ad/adr-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adr-tools/package.nix b/pkgs/by-name/ad/adr-tools/package.nix
index 72a84210ca58..4dfb30d2660c 100644
--- a/pkgs/by-name/ad/adr-tools/package.nix
+++ b/pkgs/by-name/ad/adr-tools/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/npryce/${pname}";
     description = "CLI tool for working with Architecture Decision Records";
-    license = licenses.cc-by-40;
+    license = licenses.gpl3;
     maintainers = [ maintainers.bbb ];
     mainProgram = "adr";
   };
