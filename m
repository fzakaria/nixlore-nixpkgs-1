From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] sbclPackages.njson: 1.2.2 -> 1.2.2-unstable-2024-03-25
Date: Sat, 01 Jun 2024 13:38:55 +0000
Message-ID: <316427.patch.b112e90d7b05@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427/commits/b112e90d7b0580624020c2329587e6a6ad011a6d
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 311aadc61da8..c901b8801277 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -264,14 +264,14 @@ let
 
   };
 
-  njson = build-asdf-system rec {
+  njson = build-asdf-system {
     pname = "njson";
-    version = "1.2.2";
+    version = "1.2.2-unstable-2024-03-25";
     src = pkgs.fetchFromGitHub {
       owner = "atlas-engineer";
       repo = "njson";
-      rev = version;
-      sha256 = "sha256-kw5DD0GJp/TeCiYATBY8GL8UKqYS6Q4j0a0eQsdcZRc=";
+      rev = "3847bc749a6f6eb1103bc21f8ef3b4f6b301e822";
+      sha256 = "sha256-TgEo2xQCIlm5pHRnh2qAW5NZBfqAcxvvQ1w901pkbck=";
     };
     lispLibs = [ super.cl-json super.com_dot_inuoe_dot_jzon];
     systems = [ "njson" "njson/cl-json" "njson/jzon"];
