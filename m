From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] sbclPackages.nfiles: 1.1.4 -> 1.1.4-unstable-2024-03-25
Date: Sat, 01 Jun 2024 13:38:57 +0000
Message-ID: <316427.patch.a55cf0ed50dd@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427/commits/a55cf0ed50dd497e00e8535f2ac0815964528dd3
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 4ea2af27326e..2bd64753851e 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -303,18 +303,18 @@ let
     lispLibs = [ super.moptilities ];
   };
 
-  nfiles = build-asdf-system rec {
+  nfiles = build-asdf-system {
     pname = "nfiles";
-    version = "1.1.4";
+    version = "1.1.4-unstable-2024-03-25";
     src = pkgs.fetchFromGitHub {
       owner = "atlas-engineer";
       repo = "nfiles";
-      rev = version;
-      sha256 = "sha256-4rhpBErQgZHcwZRblxgiYaUmKalvllSbJjnRteDVH6k=";
+      rev = "a0c5514963c77e7bdf4b5f7ddda20fb1f158daa0";
+      sha256 = "sha256-hJbpOcEF+HmOwM8Uu8+2cW4Dky1vEiLwk6rON2LEzLw=";
     };
     lispLibs = [
       self.nclasses
-      super.quri
+      self.quri_20240328
       super.alexandria
       super.iolib
       super.serapeum
