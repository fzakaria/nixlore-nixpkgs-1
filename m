From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.camlp5:_8.03.00_=E2=86=92_8.03.01?=
Date: Mon, 27 Jan 2025 06:48:48 +0000
Message-ID: <377220.patch.70a19fd61446@nixpkgs.nixlore.dev>
In-Reply-To: <377220@nixpkgs.nixlore.dev>
References: <377220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377220/commits/70a19fd61446c4098d0ae2597a496cb19bf11a02
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/camlp5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
index 59189e3f2139..afcaa4d183ee 100644
--- a/pkgs/development/tools/ocaml/camlp5/default.nix
+++ b/pkgs/development/tools/ocaml/camlp5/default.nix
@@ -21,13 +21,13 @@ else
     params =
       if lib.versionAtLeast ocaml.version "4.12" && !legacy then
         rec {
-          version = "8.03.00";
+          version = "8.03.01";
 
           src = fetchFromGitHub {
             owner = "camlp5";
             repo = "camlp5";
             rev = version;
-            hash = "sha256-hu/279gBvUc7Z4jM6EHiar6Wm4vjkGXl+7bxowj+vlM=";
+            hash = "sha256-GnNSCfnizazMT5kgib7u5PIb2kWsnqpL33RsPEK4JvM=";
           };
 
           nativeBuildInputs = [
