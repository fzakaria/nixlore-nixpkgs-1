From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.odds: small fixes
Date: Mon, 06 Jan 2025 07:04:59 +0000
Message-ID: <371357.patch.b5b41d499ef8@nixpkgs.nixlore.dev>
In-Reply-To: <371357@nixpkgs.nixlore.dev>
References: <371357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371357/commits/b5b41d499ef8b1564644aeeec2f58ac624c0219e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odds/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/odds/default.nix b/pkgs/development/ocaml-modules/odds/default.nix
index 2c2d58978090..058afef3d8aa 100644
--- a/pkgs/development/ocaml-modules/odds/default.nix
+++ b/pkgs/development/ocaml-modules/odds/default.nix
@@ -9,7 +9,7 @@ buildDunePackage rec {
   pname = "odds";
   version = "1.2";
 
-  minimalOcamlVersion = "5.0.0";
+  minimalOCamlVersion = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "raphael-proust";
@@ -18,7 +18,7 @@ buildDunePackage rec {
     hash = "sha256-tPDowkpsJQKCoeuXOb9zPORoudUvkRBZ3OzkH2QE2zg=";
   };
 
-  propagatedBuildInputs = [
+  buildInputs = [
     cmdliner
   ];
 
