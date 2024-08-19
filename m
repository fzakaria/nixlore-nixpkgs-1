From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ezjsonm-encoding: 2.0.0 -> 2.1.0
Date: Mon, 19 Aug 2024 01:52:54 +0000
Message-ID: <335715.patch.3ce5bb51f2f9@nixpkgs.nixlore.dev>
In-Reply-To: <335715@nixpkgs.nixlore.dev>
References: <335715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335715/commits/3ce5bb51f2f9e4ad979e0e45fab857be72e1d657
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix b/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix
index ec81d52da687..3a5b047903ad 100644
--- a/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix
+++ b/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix
@@ -2,11 +2,11 @@
 
 buildDunePackage rec {
   pname = "ezjsonm-encoding";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/lthms/ezjsonm-encoding/releases/download/${version}/ezjsonm-encoding-${version}.tbz";
-    hash = "sha256-e5OPcbbQLr16ANFNZ5i10LjlHgwcRTCYhyvOhVk22yI=";
+    hash = "sha256-qR8Nn3pL1K33qTBLkElaqsTjLjudtI8IMe0GEK08qW4=";
   };
 
   propagatedBuildInputs = [ ezjsonm ];
