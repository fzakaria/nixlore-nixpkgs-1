From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlbuild: 0.15.0 -> 0.16.1
Date: Fri, 14 Feb 2025 03:31:17 +0000
Message-ID: <381938.patch.a6d3a11af3c8@nixpkgs.nixlore.dev>
In-Reply-To: <381938@nixpkgs.nixlore.dev>
References: <381938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381938/commits/a6d3a11af3c8c63eb077a1360d1bb2e827bc9f53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocamlbuild/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlbuild/default.nix b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
index a383d3760890..03460b3b5548 100644
--- a/pkgs/development/tools/ocaml/ocamlbuild/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   ocaml,
   findlib,
-  version ? if lib.versionAtLeast ocaml.version "4.08" then "0.15.0" else "0.14.3",
+  version ? if lib.versionAtLeast ocaml.version "4.08" then "0.16.1" else "0.14.3",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash =
       {
         "0.14.3" = "sha256-dfcNu4ugOYu/M0rRQla7lXum/g1UzncdLGmpPYo0QUM=";
-        "0.15.0" = "sha256-j4Nd5flyvshIo+XFtBS0fKqdd9YcxYsjE7ty6rZLDRc=";
+        "0.16.1" = "sha256-RpHVX0o4QduN73j+omlZlycRJaGZWfwHO5kq/WsEGZE=";
       }
       ."${finalAttrs.version}";
   };
