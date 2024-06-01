From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] sbclPackages.nclasses: 0.6.1 -> 0.6.1-unstable-2024-03-25
Date: Sat, 01 Jun 2024 13:38:56 +0000
Message-ID: <316427.patch.a25890f50a9a@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427/commits/a25890f50a9ac65d3efdbd574fe7a7ebd05e6ef5
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index c901b8801277..4ea2af27326e 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -291,14 +291,14 @@ let
 
   };
 
-  nclasses = build-asdf-system rec {
+  nclasses = build-asdf-system {
     pname = "nclasses";
-    version = "0.6.1";
+    version = "0.6.1-unstable-2024-03-25";
     src = pkgs.fetchFromGitHub {
       owner = "atlas-engineer";
       repo = "nclasses";
-      rev = version;
-      sha256 = "sha256-foXmaLxMYMFieB2Yd2iPsU4EX5kLXq7kyElqGZ47OgI=";
+      rev = "ad74d75c4eb0f0a626c618b0547709e6b04827ac";
+      sha256 = "sha256-Vh+Hm0C/YGz3MGvSbKLcOl+KQZ/7Dm/IG7twTNWhAPs=";
     };
     lispLibs = [ super.moptilities ];
   };
