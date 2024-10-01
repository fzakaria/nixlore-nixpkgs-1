From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.ocaml-sat-solvers: use minimalOCamlVersion
Date: Tue, 01 Oct 2024 13:41:34 +0000
Message-ID: <345708.patch.194c9c2c4dfb@nixpkgs.nixlore.dev>
In-Reply-To: <345708@nixpkgs.nixlore.dev>
References: <345708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345708/commits/194c9c2c4dfb10b02a26afe55ec0561a42a421d3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix b/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
index c7779b098e73..083a66e5178c 100644
--- a/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
@@ -4,7 +4,7 @@ buildOasisPackage rec {
   pname = "ocaml-sat-solvers";
   version = "0.4";
 
-  minimumOCamlVersion = "4.03.0";
+  minimalOCamlVersion = "4.03.0";
 
   src = fetchFromGitHub {
     owner  = "tcsprojects";
