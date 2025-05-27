From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.containers: 3.15 -> 3.16
Date: Tue, 27 May 2025 22:26:55 +0000
Message-ID: <411552.patch.0f336fdf48ee@nixpkgs.nixlore.dev>
In-Reply-To: <411552@nixpkgs.nixlore.dev>
References: <411552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411552/commits/0f336fdf48ee54ecdf9471eab64a67d723da24ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/containers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/containers/default.nix b/pkgs/development/ocaml-modules/containers/default.nix
index 804cea216a4b..c5888c737a5a 100644
--- a/pkgs/development/ocaml-modules/containers/default.nix
+++ b/pkgs/development/ocaml-modules/containers/default.nix
@@ -14,7 +14,7 @@
 }:
 
 buildDunePackage rec {
-  version = "3.15";
+  version = "3.16";
   pname = "containers";
 
   minimalOCamlVersion = "4.08";
@@ -23,7 +23,7 @@ buildDunePackage rec {
     owner = "c-cube";
     repo = "ocaml-containers";
     rev = "v${version}";
-    hash = "sha256-PMtyJOuw+9u6rF5EGif/66ZSbkTu1Msgke9JVpDWC1c=";
+    hash = "sha256-WaHAZRLjaEJUba/I2r3Yof/iUqA3PFUuVbzm88izG1k=";
   };
 
   buildInputs = [ dune-configurator ];
