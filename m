From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wkhtmltopdf: fix name attribute
Date: Fri, 25 Apr 2025 15:24:45 +0000
Message-ID: <401786.patch.bfc96a7e7ccf@nixpkgs.nixlore.dev>
In-Reply-To: <401786@nixpkgs.nixlore.dev>
References: <401786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401786/commits/bfc96a7e7ccfc740f771b0de4dd5614d877a2788
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wk/wkhtmltopdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix
index 030f6610cbad..67c5d26ef8ef 100644
--- a/pkgs/by-name/wk/wkhtmltopdf/package.nix
+++ b/pkgs/by-name/wk/wkhtmltopdf/package.nix
@@ -90,7 +90,7 @@ let
 in
 stdenv.mkDerivation (
   {
-    pname = "wkhtmltopdf";
+    name = "wkhtmltopdf";
 
     dontStrip = true;
 
