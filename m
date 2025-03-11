From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.fmt: 0.9.0 -> 0.10.0
Date: Tue, 11 Mar 2025 02:33:01 +0000
Message-ID: <388870.patch.fdaf567fed41@nixpkgs.nixlore.dev>
In-Reply-To: <388870@nixpkgs.nixlore.dev>
References: <388870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388870/commits/fdaf567fed415a6d65138668e8bb0fbaca48890a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/fmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fmt/default.nix b/pkgs/development/ocaml-modules/fmt/default.nix
index bd86aa8f68b9..b46f9acd8800 100644
--- a/pkgs/development/ocaml-modules/fmt/default.nix
+++ b/pkgs/development/ocaml-modules/fmt/default.nix
@@ -14,12 +14,12 @@ if lib.versionOlder ocaml.version "4.08" then
 else
 
   stdenv.mkDerivation rec {
-    version = "0.9.0";
+    version = "0.10.0";
     pname = "ocaml${ocaml.version}-fmt";
 
     src = fetchurl {
       url = "https://erratique.ch/software/fmt/releases/fmt-${version}.tbz";
-      sha256 = "sha256-8fsggFoi3XWhN9cnBKNw53ic9r32OUjmgX0cImwUEmE=";
+      sha256 = "sha256-eDgec+FW2F85LzfkKFqsmYd3MWWZsBIXMhlXT3xdKZc=";
     };
 
     nativeBuildInputs = [
