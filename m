From: "Ovyerus" <ovy@ovyerus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qimgv: 1.0.3-alpha -> 1.0.3-unstable-2024-10-11
Date: Thu, 19 Dec 2024 00:13:58 +0000
Message-ID: <366375.patch.605a7ee46b79@nixpkgs.nixlore.dev>
In-Reply-To: <366375@nixpkgs.nixlore.dev>
References: <366375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366375/commits/605a7ee46b79d4beecf690906c1d816b5a8cd2c0
X-GitHub-Login: Ovyerus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qimgv/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
index 6bd3fabee5e1..338bd5ff3f14 100644
--- a/pkgs/applications/graphics/qimgv/default.nix
+++ b/pkgs/applications/graphics/qimgv/default.nix
@@ -12,17 +12,18 @@
   qtbase,
   qtimageformats,
   qtsvg,
+  qttools,
 }:
 
 mkDerivation rec {
   pname = "qimgv";
-  version = "1.0.3-alpha";
+  version = "1.0.3-unstable-2024-10-11";
 
   src = fetchFromGitHub {
     owner = "easymodo";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-fHMSo8zlOl9Lt8nYwClUzON4TPB9Ogwven+TidsesxY=";
+    rev = "a4d475fae07847be7c106cb628fb97dad51ab920";
+    sha256 = "sha256-iURUJiPe8hbCnpaf6lk8OVSzVqrJKGab889yOic5yLI=";
   };
 
   nativeBuildInputs = [
@@ -41,6 +42,7 @@ mkDerivation rec {
     qtbase
     qtimageformats
     qtsvg
+    qttools
   ];
 
   postPatch = ''
