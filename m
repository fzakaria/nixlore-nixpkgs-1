From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.extlib-1-7-7: 1.7.7 -> 1.8.0
Date: Mon, 11 Mar 2024 06:17:56 +0000
Message-ID: <294917.patch.1a1bb8368268@nixpkgs.nixlore.dev>
In-Reply-To: <294917@nixpkgs.nixlore.dev>
References: <294917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294917/commits/1a1bb836826825d3ec7c4b3ecb947a87579f7c3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/extlib/1.7.7.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/extlib/1.7.7.nix b/pkgs/development/ocaml-modules/extlib/1.7.7.nix
index 7ab61a146a95..58bf6af1b117 100644
--- a/pkgs/development/ocaml-modules/extlib/1.7.7.nix
+++ b/pkgs/development/ocaml-modules/extlib/1.7.7.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-extlib";
-  version = "1.7.7";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "https://ygrek.org/p/release/ocaml-extlib/extlib-${version}.tar.gz";
-    sha256 = "1sxmzc1mx3kg62j8kbk0dxkx8mkf1rn70h542cjzrziflznap0s1";
+    sha256 = "sha256-lkJ38AEoCo7d/AjgcB1Zygxr3F0FIxOz5A5QiPbUXXA=";
   };
 
   nativeBuildInputs = [ ocaml findlib cppo ];
