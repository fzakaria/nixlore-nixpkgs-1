From: "PL" <kar@karitham.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/security/vals/default.nix
Date: Thu, 21 Mar 2024 15:35:59 +0000
Message-ID: <297746.patch.cc6cff713acf@nixpkgs.nixlore.dev>
In-Reply-To: <297746@nixpkgs.nixlore.dev>
References: <297746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297746/commits/cc6cff713acf695228521fab2015eafea4c20ed9
X-GitHub-Login: karitham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Stephan Hesselmann <login@stephan.sh>
---
 pkgs/tools/security/vals/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/vals/default.nix b/pkgs/tools/security/vals/default.nix
index bcf90457c7ad..4196ef3d8ac6 100644
--- a/pkgs/tools/security/vals/default.nix
+++ b/pkgs/tools/security/vals/default.nix
@@ -13,7 +13,6 @@ buildGoModule rec {
 
   vendorHash = "sha256-b4GmDzRvWQzoKzQo7am/3M9cFqO+QNW4UxlWZrPswiA=";
 
-
   ldflags = [
     "-s"
     "-w"
