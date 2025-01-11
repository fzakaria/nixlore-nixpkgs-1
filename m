From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_ocamlPackages.patch:_require_OCaml_=E2=89=A5_4.03?=
Date: Sat, 11 Jan 2025 10:02:31 +0000
Message-ID: <372893.patch.1e3231c003e1@nixpkgs.nixlore.dev>
In-Reply-To: <372893@nixpkgs.nixlore.dev>
References: <372893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372893/commits/1e3231c003e14167c37542ff3dfea9bce2c83b3e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/patch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/patch/default.nix b/pkgs/development/ocaml-modules/patch/default.nix
index 623a79a692ef..2615b3d3e4ac 100644
--- a/pkgs/development/ocaml-modules/patch/default.nix
+++ b/pkgs/development/ocaml-modules/patch/default.nix
@@ -11,6 +11,8 @@ buildDunePackage rec {
   pname = "patch";
   version = "2.0.0";
 
+  minimalOCamlVersion = "4.03";
+
   src = fetchFromGitHub {
     owner = "hannesm";
     repo = "patch";
