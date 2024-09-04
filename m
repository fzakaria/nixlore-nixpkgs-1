From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uglify-js: add meta.changelog
Date: Wed, 04 Sep 2024 01:05:29 +0000
Message-ID: <339380.patch.d990a4de512c@nixpkgs.nixlore.dev>
In-Reply-To: <339380@nixpkgs.nixlore.dev>
References: <339380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339380/commits/d990a4de512cd503d42571d01130dc81922b0d8c
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/uglify-js/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ug/uglify-js/package.nix b/pkgs/by-name/ug/uglify-js/package.nix
index 4056c78af31f..910ce0dc4e2e 100644
--- a/pkgs/by-name/ug/uglify-js/package.nix
+++ b/pkgs/by-name/ug/uglify-js/package.nix
@@ -54,6 +54,7 @@ buildNpmPackage rec {
 
   meta = {
     homepage = "https://github.com/mishoo/UglifyJS";
+    changelog = "https://github.com/mishoo/UglifyJS/releases/tag/v" + version;
     description = "JavaScript parser / mangler / compressor / beautifier toolkit";
     mainProgram = "uglifyjs";
     license = lib.licenses.bsd2;
