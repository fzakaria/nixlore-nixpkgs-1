From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mlbdd: 0.7.2 -> 0.7.3
Date: Sun, 13 Oct 2024 13:04:37 +0000
Message-ID: <348255.patch.ee1e5de4fa5a@nixpkgs.nixlore.dev>
In-Reply-To: <348255@nixpkgs.nixlore.dev>
References: <348255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348255/commits/ee1e5de4fa5a33b2451a816bd6ad27c762c5cc54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mlbdd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mlbdd/default.nix b/pkgs/development/ocaml-modules/mlbdd/default.nix
index 0392597c2f3b..dfdd1fdc8f3f 100644
--- a/pkgs/development/ocaml-modules/mlbdd/default.nix
+++ b/pkgs/development/ocaml-modules/mlbdd/default.nix
@@ -7,15 +7,15 @@
 
 buildDunePackage {
   pname = "mlbdd";
-  version = "0.7.2";
+  version = "0.7.3";
 
   minimalOCamlVersion = "4.04";
 
   src = fetchFromGitHub {
     owner = "arlencox";
     repo = "mlbdd";
-    rev = "v0.7.2";
-    hash = "sha256-GRkaUL8LQDdQx9mPvlJIXatgRfen/zKt+nGLiH7Mfvs=";
+    rev = "v0.7.3";
+    hash = "sha256-TUdgx+B5341VJsnP7iTHID7hNC+5G/I2xNM5F3mdb/A=";
   };
 
   checkInputs = [ ounit ];
