From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tezt: 4.0.0 -> 4.1.0
Date: Wed, 24 Jul 2024 00:59:44 +0000
Message-ID: <329545.patch.b356b7e8a3a8@nixpkgs.nixlore.dev>
In-Reply-To: <329545@nixpkgs.nixlore.dev>
References: <329545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329545/commits/b356b7e8a3a823e286130762ae6cf090a167b34b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tezt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tezt/default.nix b/pkgs/development/ocaml-modules/tezt/default.nix
index afad07e77917..0dc05750896a 100644
--- a/pkgs/development/ocaml-modules/tezt/default.nix
+++ b/pkgs/development/ocaml-modules/tezt/default.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage rec {
   pname = "tezt";
-  version = "4.0.0";
+  version = "4.1.0";
 
   minimalOCamlVersion = "4.12";
 
@@ -17,7 +17,7 @@ buildDunePackage rec {
     owner = "nomadic-labs";
     repo = pname;
     rev = version;
-    hash = "sha256-waFjE/yR+XAJOew1YsCnbvsJR8oe9gflyVj4yXAvNuM=";
+    hash = "sha256-1Cl/GOB+MDPJIl/6600PLTSL+vCYcAZGjedd6hr7rJw=";
   };
 
   propagatedBuildInputs = [
