From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lego: 5.6.0 -> 5.10.2
Date: Fri, 11 Dec 2026 17:30:22 +0000
Message-ID: <600920.patch.4b323b9c8083@nixpkgs.nixlore.dev>
In-Reply-To: <600920@nixpkgs.nixlore.dev>
References: <600920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600920/commits/4b323b9c8083ef965e3a672cf15560a0ceac653b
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
https://github.com/go-acme/lego/releases/tag/v5.10.1
https://github.com/go-acme/lego/releases/tag/v5.10.2

https://github.com/go-acme/lego/compare/v5.6.0...v5.10.1
---
 pkgs/by-name/le/lego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index f1c0eda67785..f99bb7ec99ef 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lego";
-  version = "5.6.0";
+  version = "5.10.2";
 
   src = fetchFromGitHub {
     owner = "go-acme";
     repo = "lego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YC6rrsRjlKYllv60mWFMlTNp8OgPGDA4Wi9/ALknkRg=";
+    hash = "sha256-KL0eTYnDIbdA+z97mSt3Lo+EUbVDsn66yWQDXHuYYgk=";
   };
 
-  vendorHash = "sha256-S7aJVA1YvgUB9q+hCuwQCOFdDrNI/uQ3v5n6uiHIT/4=";
+  vendorHash = "sha256-UdFPKwRd5nBJ8TS3EnDdPA6YGhHdAFznUyAcxgc5NUc=";
 
   doCheck = false;
 
