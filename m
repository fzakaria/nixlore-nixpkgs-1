From: "MarkTanui" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] redocly: Fix formatting
Date: Fri, 28 Mar 2025 06:02:01 +0000
Message-ID: <393902.patch.474dbd006397@nixpkgs.nixlore.dev>
In-Reply-To: <393902@nixpkgs.nixlore.dev>
References: <393902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393902/commits/474dbd006397f89cec2a94ab0115a17d26a568bc
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redocly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index 8feb528714fa..83833d6f85c5 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -48,7 +48,7 @@ buildNpmPackage rec {
     chmod +x $out/bin/redocly
   '';
 
-  passthru = {  
+  passthru = {
     tests.version = testers.testVersion { package = redocly; };
   };
 
