From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lego: 4.19.2 -> 4.20.2
Date: Tue, 12 Nov 2024 09:21:11 +0000
Message-ID: <355382.patch.9d3009f6e148@nixpkgs.nixlore.dev>
In-Reply-To: <355382@nixpkgs.nixlore.dev>
References: <355382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355382/commits/9d3009f6e1486774b6c4928309c5919132ee31c1
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index 10059ac5bd0b..41cb1cf282b4 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "lego";
-  version = "4.19.2";
+  version = "4.20.2";
 
   src = fetchFromGitHub {
     owner = "go-acme";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-O4lzOZUiicmahxcbzPsEU2+tPDTCUun2JLeWZjpTZIQ=";
+    hash = "sha256-5qqshbxdsOR65zeUo1ebF+c+nbbgXD/8dvR9zqJsJcI=";
   };
 
-  vendorHash = "sha256-BcE/8pxQdJp9vttLo4wDSUswJnaBhIn/mlt3ZcOf2wA=";
+  vendorHash = "sha256-AfCY86Kn0pO2Uq93rCH513dDdcbyfD08/KNRFL7dFes=";
 
   doCheck = false;
 
