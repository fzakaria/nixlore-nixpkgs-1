From: "Niklas Halonen" <niklas.halonen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] leanblueprint: 0.0.10 -> 0.0.18
Date: Fri, 20 Jun 2025 18:23:14 +0000
Message-ID: <418490.patch.3c10fbee8969@nixpkgs.nixlore.dev>
In-Reply-To: <418490@nixpkgs.nixlore.dev>
References: <418490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418490/commits/3c10fbee896951c505a6591b4b0cb39207859574
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/leanblueprint/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/leanblueprint/default.nix b/pkgs/development/python-modules/leanblueprint/default.nix
index 20a8a51b0a7d..20bbc5cc1035 100644
--- a/pkgs/development/python-modules/leanblueprint/default.nix
+++ b/pkgs/development/python-modules/leanblueprint/default.nix
@@ -17,16 +17,16 @@
   jinja2,
   gitpython,
 }:
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "leanblueprint";
-  version = "0.0.10";
+  version = "0.0.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "leanblueprint";
     owner = "PatrickMassot";
-    rev = "v0.0.10";
-    hash = "sha256-CUYdxEXgTf2vKDiOoeW4RV6tQ6prFhA4qMc0olZtZBM=";
+    tag = "v${version}";
+    hash = "sha256-kikeLc0huJHe4Fq207U8sdRrH26bzpo+IVKjsLnrWgY=";
   };
 
   build-system = [ setuptools ];
