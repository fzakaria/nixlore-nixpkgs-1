From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] ocamlPackages.cil: update homepage
Date: Sat, 04 Jan 2025 18:27:17 +0000
Message-ID: <370930.patch.ba5fc34f1f29@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/ba5fc34f1f290d13faa963325ae95c1a61b1df4b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/cil/default.nix b/pkgs/development/ocaml-modules/cil/default.nix
index 73e37f9281bc..da1c0aa10c2b 100644
--- a/pkgs/development/ocaml-modules/cil/default.nix
+++ b/pkgs/development/ocaml-modules/cil/default.nix
@@ -39,7 +39,7 @@ else
     prefixKey = "-prefix=";
 
     meta = with lib; {
-      homepage = "http://kerneis.github.io/cil/";
+      homepage = "https://sourceforge.net/projects/cil/";
       description = "Front-end for the C programming language that facilitates program analysis and transformation";
       license = licenses.bsd3;
       maintainers = [ maintainers.vbgl ];
