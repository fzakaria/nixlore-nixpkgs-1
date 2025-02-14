From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.visitors: 20210608 -> 20250212
Date: Fri, 14 Feb 2025 01:30:13 +0000
Message-ID: <381913.patch.942907da9f43@nixpkgs.nixlore.dev>
In-Reply-To: <381913@nixpkgs.nixlore.dev>
References: <381913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381913/commits/942907da9f4396a14a56884752f3441f896a575a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/visitors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/visitors/default.nix b/pkgs/development/ocaml-modules/visitors/default.nix
index f2115d16ee4b..b4459cfaae65 100644
--- a/pkgs/development/ocaml-modules/visitors/default.nix
+++ b/pkgs/development/ocaml-modules/visitors/default.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage rec {
   pname = "visitors";
-  version = "20210608";
+  version = "20250212";
 
   duneVersion = "3";
 
@@ -20,7 +20,7 @@ buildDunePackage rec {
     repo = pname;
     rev = version;
     domain = "gitlab.inria.fr";
-    sha256 = "1p75x5yqwbwv8yb2gz15rfl3znipy59r45d1f4vcjdghhjws6q2a";
+    sha256 = "sha256-AFD4+vriwVGt6lzDyIDuIMadakcgB4j235yty5qqFgQ=";
   };
 
   propagatedBuildInputs = [
