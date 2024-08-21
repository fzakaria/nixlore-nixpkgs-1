From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mccs: 1.1+17 -> 1.1+18
Date: Wed, 21 Aug 2024 13:38:26 +0000
Message-ID: <336327.patch.e4973c6bdf33@nixpkgs.nixlore.dev>
In-Reply-To: <336327@nixpkgs.nixlore.dev>
References: <336327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336327/commits/e4973c6bdf33c2924bc186b06dd0db6074382feb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mccs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mccs/default.nix b/pkgs/development/ocaml-modules/mccs/default.nix
index 2c0fa7186e84..cb77d21479ca 100644
--- a/pkgs/development/ocaml-modules/mccs/default.nix
+++ b/pkgs/development/ocaml-modules/mccs/default.nix
@@ -2,13 +2,13 @@
 
 buildDunePackage rec {
   pname = "mccs";
-  version = "1.1+17";
+  version = "1.1+18";
 
   src = fetchFromGitHub {
     owner = "AltGr";
     repo = "ocaml-mccs";
     rev = version;
-    hash = "sha256-0NZF2W/eWwZRXnMJh9LmOdbE/CRDYeLUUx6ty4irP6U=";
+    hash = "sha256-Swfqq7O5KASf1nkK/lgIO9byWDUv1FiWh8cNULF7wfI=";
   };
 
   propagatedBuildInputs = [
