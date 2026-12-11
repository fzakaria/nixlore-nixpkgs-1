From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lego: 5.6.0 -> 5.10.0
Date: Fri, 11 Dec 2026 17:30:22 +0000
Message-ID: <600920.patch.b27cd20be6e1@nixpkgs.nixlore.dev>
In-Reply-To: <600920@nixpkgs.nixlore.dev>
References: <600920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600920/commits/b27cd20be6e1743fd4664ccf819f0a1351744aaa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/go-acme/lego/releases/tag/v5.7.0
https://github.com/go-acme/lego/releases/tag/v5.8.0
https://github.com/go-acme/lego/releases/tag/v5.8.1
https://github.com/go-acme/lego/releases/tag/v5.8.2
https://github.com/go-acme/lego/releases/tag/v5.9.0
https://github.com/go-acme/lego/releases/tag/v5.10.0

https://github.com/go-acme/lego/compare/v5.6.0...v5.10.0
---
 pkgs/by-name/le/lego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index f1c0eda67785..e5374d0eb0ba 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lego";
-  version = "5.6.0";
+  version = "5.10.0";
 
   src = fetchFromGitHub {
     owner = "go-acme";
     repo = "lego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YC6rrsRjlKYllv60mWFMlTNp8OgPGDA4Wi9/ALknkRg=";
+    hash = "sha256-NzDHicsElyyK0T2gGEl861Rx5ugsr6rSYz8m65wqF4U=";
   };
 
-  vendorHash = "sha256-S7aJVA1YvgUB9q+hCuwQCOFdDrNI/uQ3v5n6uiHIT/4=";
+  vendorHash = "sha256-WcIYPwadoEkpwY7uruAm7Pv/8+/2mmuL301pooJfQfg=";
 
   doCheck = false;
 
