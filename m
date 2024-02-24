From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.extlib-1-7-7: 1.7.7 -> 1.7.9
Date: Sat, 24 Feb 2024 09:50:29 +0000
Message-ID: <291096.patch.7a4affee05c8@nixpkgs.nixlore.dev>
In-Reply-To: <291096@nixpkgs.nixlore.dev>
References: <291096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291096/commits/7a4affee05c83f6586746eeee0fd3c8984cb91c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/extlib/1.7.7.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/extlib/1.7.7.nix b/pkgs/development/ocaml-modules/extlib/1.7.7.nix
index 7ab61a146a95..6b13f76c7745 100644
--- a/pkgs/development/ocaml-modules/extlib/1.7.7.nix
+++ b/pkgs/development/ocaml-modules/extlib/1.7.7.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-extlib";
-  version = "1.7.7";
+  version = "1.7.9";
 
   src = fetchurl {
     url = "https://ygrek.org/p/release/ocaml-extlib/extlib-${version}.tar.gz";
-    sha256 = "1sxmzc1mx3kg62j8kbk0dxkx8mkf1rn70h542cjzrziflznap0s1";
+    sha256 = "sha256-WN5N3gFt6wC08zlWq5aXKC9OYHxkUuPTj44RZAX/zcs=";
   };
 
   nativeBuildInputs = [ ocaml findlib cppo ];
