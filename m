From: =?utf-8?q?Joel_H=C3=B6ner?= <athre0z@zyantific.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zydis: 4.1.0 -> 4.1.1
Date: Sun, 16 Feb 2025 00:30:03 +0000
Message-ID: <382450.patch.0e841a6ada72@nixpkgs.nixlore.dev>
In-Reply-To: <382450@nixpkgs.nixlore.dev>
References: <382450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382450/commits/0e841a6ada72d631f58be791c73a0b43deb1f5dc
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zy/zydis/package.nix | 4 ++--
 pkgs/by-name/zy/zydis/zycore.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zy/zydis/package.nix b/pkgs/by-name/zy/zydis/package.nix
index 2c8447953be0..f02b1e6b1713 100644
--- a/pkgs/by-name/zy/zydis/package.nix
+++ b/pkgs/by-name/zy/zydis/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "zydis";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "zyantific";
     repo = "zydis";
     rev = "v${version}";
-    hash = "sha256-akusu0T7q5RX4KGtjRqqOFpW5i9Bd1L4RVZt8Rg3PJY=";
+    hash = "sha256-6J4pTUm3xQXwlQNBldjXVWRcse+auSFJtxGWaPRVzLg=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/zy/zydis/zycore.nix b/pkgs/by-name/zy/zydis/zycore.nix
index 0cb0ff7c49f9..b55e4ec46f2e 100644
--- a/pkgs/by-name/zy/zydis/zycore.nix
+++ b/pkgs/by-name/zy/zydis/zycore.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zycore";
-  version = "1.5.0";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "zyantific";
     repo = "zycore-c";
     rev = "v${version}";
-    hash = "sha256-Kz51EIaw4RwrOKXhuDXAFieGF1mS+HL06gEuj+cVJmk=";
+    hash = "sha256-/RQl43gx3CO0OxH1syz4l3E4+/m46ql+HKVyuC1x4sA=";
   };
 
   nativeBuildInputs = [ cmake ];
