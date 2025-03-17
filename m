From: "TrollMii" <140972023+TrollMii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/36] Update pkgs/by-name/is/isobiscuit/package.nix
Date: Mon, 17 Mar 2025 13:58:25 +0000
Message-ID: <390678.patch.57ff95807ab8@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/57ff95807ab80f13adb610a79f374e1b00f3e732
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/is/isobiscuit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 6c2606d28df9..efae2b9576ca 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     sha256 = "03ivhmh9ikc51mi2547m0my2fvgicgnnc40lqjgc8g276imfhq13";
   };
 
-  format = "pyproject";
+  pyproject = true;
 
   build-system = with python3Packages; [
     poetry-core
