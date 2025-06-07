From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.bitwuzla-cxx: add meta.longDescription
Date: Sat, 07 Jun 2025 07:27:52 +0000
Message-ID: <414671.patch.a98453f8f3b8@nixpkgs.nixlore.dev>
In-Reply-To: <414671@nixpkgs.nixlore.dev>
References: <414671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414671/commits/a98453f8f3b82d7cfd460d248ed383f1dca714a3
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
index 63fa0fe756b1..2af2d2bc7a27 100644
--- a/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
+++ b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
@@ -20,6 +20,11 @@ buildDunePackage rec {
 
   meta = {
     description = "OCaml binding for the SMT solver Bitwuzla C++ API";
+    longDescription = ''
+      OCaml binding for the SMT solver Bitwuzla C++ API.
+
+      Bitwuzla is a Satisfiability Modulo Theories (SMT) solver for the theories of fixed-size bit-vectors, arrays and uninterpreted functions and their combinations. Its name is derived from an Austrian dialect expression that can be translated as “someone who tinkers with bits”.
+    '';
     homepage = "https://bitwuzla.github.io/";
     changelog = "https://raw.githubusercontent.com/bitwuzla/ocaml-bitwuzla/refs/tags/${version}/CHANGES.md";
     license = lib.licenses.mit;
