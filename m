From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.reactivedata: 0.3 -> 0.3.1
Date: Mon, 03 Mar 2025 20:39:58 +0000
Message-ID: <386825.patch.c6712efead39@nixpkgs.nixlore.dev>
In-Reply-To: <386825@nixpkgs.nixlore.dev>
References: <386825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386825/commits/c6712efead39f8b3d6db8db57fd4d5183ecd5912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/reactivedata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/reactivedata/default.nix b/pkgs/development/ocaml-modules/reactivedata/default.nix
index 1e5042d1ee5d..8d01acc1afb9 100644
--- a/pkgs/development/ocaml-modules/reactivedata/default.nix
+++ b/pkgs/development/ocaml-modules/reactivedata/default.nix
@@ -7,7 +7,7 @@
 
 buildDunePackage rec {
   pname = "reactiveData";
-  version = "0.3";
+  version = "0.3.1";
   duneVersion = "3";
   minimalOCamlVersion = "4.08";
 
@@ -15,7 +15,7 @@ buildDunePackage rec {
     owner = "ocsigen";
     repo = "reactiveData";
     rev = version;
-    sha256 = "sha256-imUphE1vMe3bYqHhgTuGT+B7uLn75acX6fAwBLh1tz4=";
+    sha256 = "sha256-MO9WMe1k2QcC5RynE6uZHohmu3QlpTHvAkvQNgu3P90=";
   };
 
   propagatedBuildInputs = [ react ];
