From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-gtk-theme: 0-unstable-2024-11-06 -> 0-unstable-2025-04-05
Date: Thu, 10 Apr 2025 08:44:01 +0000
Message-ID: <397622.patch.ed05b9de7de8@nixpkgs.nixlore.dev>
In-Reply-To: <397622@nixpkgs.nixlore.dev>
References: <397622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397622/commits/ed05b9de7de89cded3c1078e6e55ba9a1d4af849
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-gtk-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-gtk-theme/package.nix b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
index 00a3f052847e..4d0debc38f25 100644
--- a/pkgs/by-name/ma/matrix-gtk-theme/package.nix
+++ b/pkgs/by-name/ma/matrix-gtk-theme/package.nix
@@ -70,13 +70,13 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2024-11-06";
+    version = "0-unstable-2025-04-05";
 
     src = fetchFromGitHub {
       owner = "D3vil0p3r";
       repo = "Matrix-GTK-Theme";
-      rev = "a91254e5827f5fb331308ecf893881bc9643f01a";
-      hash = "sha256-XiXKzXzzWcJIfEV8ngczovyjCqH7uX8tToihq66q+jo=";
+      rev = "ec6ab20bb286777cc118f402a5af4310a4831512";
+      hash = "sha256-7vj+1RZPr5lbzV36ajiMwQ2yi90c0QBnG96U7Zfelms=";
     };
 
     propagatedUserEnvPkgs = [ gtk-engine-murrine ];
