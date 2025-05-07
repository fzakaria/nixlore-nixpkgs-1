From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfst: 3.16.0 -> 3.16.2
Date: Wed, 07 May 2025 21:52:01 +0000
Message-ID: <405072.patch.aa7888f50e14@nixpkgs.nixlore.dev>
In-Reply-To: <405072@nixpkgs.nixlore.dev>
References: <405072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405072/commits/aa7888f50e14ffc3577483a1ac826acd8c64e54a
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hf/hfst/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hf/hfst/package.nix b/pkgs/by-name/hf/hfst/package.nix
index 47c17f0cf0be..14fc07ed8aae 100644
--- a/pkgs/by-name/hf/hfst/package.nix
+++ b/pkgs/by-name/hf/hfst/package.nix
@@ -11,17 +11,18 @@
   swig,
   pkg-config,
   zlib,
+  openfst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hfst";
-  version = "3.16.0";
+  version = "3.16.2";
 
   src = fetchFromGitHub {
     owner = "hfst";
     repo = "hfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2ST0s08Pcp+hTn7rUTgPE1QkH6PPWtiuFezXV3QW0kU=";
+    hash = "sha256-Vp9rSQYNK991fCoEcW7tpVxCOemW2RFt0LujLGHFGVQ=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     icu
     zlib
+    openfst
   ];
 
   configureFlags = [
